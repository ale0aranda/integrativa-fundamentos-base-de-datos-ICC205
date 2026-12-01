-- Proyecto Integrativo ICC205: creación del modelo y carga inicial de datos.
IF DB_ID(N'DB_Vtas_Pacifico_GrupoG05') IS NULL
BEGIN
    CREATE DATABASE DB_Vtas_Pacifico_GrupoG05;
END;
GO

USE DB_Vtas_Pacifico_GrupoG05;


GO
CREATE TABLE Region (
    id_region     INT          IDENTITY (1, 1) PRIMARY KEY,
    nombre_region VARCHAR (50) NOT NULL UNIQUE CHECK (nombre_region IN ('Bajío', 'Centro', 'Norte', 'Occidente'))
);

CREATE TABLE Estado (
    id_estado     INT          IDENTITY (1, 1) PRIMARY KEY,
    nombre_estado VARCHAR (80) NOT NULL UNIQUE,
    id_region     INT          NOT NULL FOREIGN KEY REFERENCES Region (id_region)
);

CREATE TABLE Ciudad (
    id_ciudad     INT           IDENTITY (1, 1) PRIMARY KEY,
    nombre_ciudad VARCHAR (100) NOT NULL,
    id_estado     INT           NOT NULL FOREIGN KEY REFERENCES Estado (id_estado)
);

CREATE TABLE Cliente (
    id_cliente     INT           IDENTITY (1, 1) PRIMARY KEY,
    nombre_cliente VARCHAR (150) NOT NULL UNIQUE,
    id_ciudad      INT           NOT NULL FOREIGN KEY REFERENCES Ciudad (id_ciudad)
);

CREATE TABLE Supervisor (
    id_supervisor     INT           IDENTITY (1, 1) PRIMARY KEY,
    nombre_supervisor VARCHAR (120) NOT NULL UNIQUE
);

CREATE TABLE Vendedor (
    id_vendedor         INT            IDENTITY (1, 1) PRIMARY KEY,
    nombre_vendedor     VARCHAR (120)  NOT NULL UNIQUE,
    porcentaje_comision DECIMAL (5, 2) NOT NULL CHECK (porcentaje_comision BETWEEN 0 AND 100),
    id_region           INT            NOT NULL FOREIGN KEY REFERENCES Region (id_region),
    id_supervisor       INT            NOT NULL FOREIGN KEY REFERENCES Supervisor (id_supervisor)
);

CREATE TABLE Forma_Pago (
    id_forma_pago INT          IDENTITY (1, 1) PRIMARY KEY,
    descripcion   VARCHAR (50) NOT NULL UNIQUE CHECK (descripcion IN ('Efectivo', 'Cheque', 'Tarjeta de crédito'))
);

CREATE TABLE Categoria (
    id_categoria     INT          IDENTITY (1, 1) PRIMARY KEY,
    nombre_categoria VARCHAR (80) NOT NULL UNIQUE
);

CREATE TABLE Producto (
    id_producto     INT             IDENTITY (1, 1) PRIMARY KEY,
    nombre_producto VARCHAR (120)   NOT NULL UNIQUE,
    precio_unitario DECIMAL (10, 2) NOT NULL CHECK (precio_unitario > 0),
    id_categoria    INT             NOT NULL FOREIGN KEY REFERENCES Categoria (id_categoria)
);

CREATE TABLE Venta (
    folio         INT  PRIMARY KEY,
    fecha_orden   DATE NOT NULL,
    id_cliente    INT  NOT NULL FOREIGN KEY REFERENCES Cliente (id_cliente),
    id_vendedor   INT  NOT NULL FOREIGN KEY REFERENCES Vendedor (id_vendedor),
    id_forma_pago INT  NOT NULL FOREIGN KEY REFERENCES Forma_Pago (id_forma_pago)
);

CREATE TABLE Detalle_Venta (
    folio       INT NOT NULL FOREIGN KEY REFERENCES Venta (folio),
    id_producto INT NOT NULL FOREIGN KEY REFERENCES Producto (id_producto),
    cantidad    INT NOT NULL CHECK (cantidad > 0),
    PRIMARY KEY (folio, id_producto)
);


GO
INSERT  INTO Region (
    nombre_region
)
VALUES              ('Bajío');

INSERT  INTO Region (
    nombre_region
)
VALUES              ('Centro');

INSERT  INTO Region (
    nombre_region
)
VALUES              ('Norte');

INSERT  INTO Region (
    nombre_region
)
VALUES              ('Occidente');


GO
INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Guanajuato', 1);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Querétaro', 1);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Ciudad de México', 2);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Estado de México', 2);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Baja California', 3);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Chihuahua', 3);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Coahuila', 3);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Nuevo León', 3);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Guerrero', 4);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Jalisco', 4);

INSERT  INTO Estado (
    nombre_estado,
    id_region
)
VALUES              ('Sinaloa', 4);


GO
INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Tijuana', 5);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Chihuahua', 6);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Ciudad de México', 3);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Torreón', 7);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Toluca', 4);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('León', 1);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Acapulco', 9);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Guadalajara', 10);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Puerto Vallarta', 10);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Monterrey', 8);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Querétaro', 2);

INSERT  INTO Ciudad (
    nombre_ciudad,
    id_estado
)
VALUES              ('Mazatlán', 11);


GO
INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa A', 4);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa AA', 12);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa BB', 5);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa C', 7);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa CC', 9);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa D', 11);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa F', 1);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa G', 2);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa H', 10);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa I', 8);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa J', 6);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa K', 3);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa L', 12);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa Y', 6);

INSERT  INTO Cliente (
    nombre_cliente,
    id_ciudad
)
VALUES               ('Empresa Z', 3);


GO
INSERT  INTO Supervisor (
    nombre_supervisor
)
VALUES                  ('Felipe Gonzalez');

INSERT  INTO Supervisor (
    nombre_supervisor
)
VALUES                  ('Juan Sanhueza');

INSERT  INTO Supervisor (
    nombre_supervisor
)
VALUES                  ('Maria de Los Angles F.');


GO
INSERT  INTO Vendedor (
    nombre_vendedor,
    porcentaje_comision,
    id_region,
    id_supervisor
)
VALUES                ('Ana del Valle Hinojosa', 4.00, 2, 2);

INSERT  INTO Vendedor (
    nombre_vendedor,
    porcentaje_comision,
    id_region,
    id_supervisor
)
VALUES                ('Andrés González Rico', 4.50, 1, 1);

INSERT  INTO Vendedor (
    nombre_vendedor,
    porcentaje_comision,
    id_region,
    id_supervisor
)
VALUES                ('José de Jesús Morales', 4.00, 4, 2);

INSERT  INTO Vendedor (
    nombre_vendedor,
    porcentaje_comision,
    id_region,
    id_supervisor
)
VALUES                ('Laura Gutiérrez Saenz', 5.50, 1, 3);

INSERT  INTO Vendedor (
    nombre_vendedor,
    porcentaje_comision,
    id_region,
    id_supervisor
)
VALUES                ('Luis Miguel Valdés Garza', 4.00, 3, 1);

INSERT  INTO Vendedor (
    nombre_vendedor,
    porcentaje_comision,
    id_region,
    id_supervisor
)
VALUES                ('Mayra Aguilar Sepúlveda', 3.00, 4, 1);

INSERT  INTO Vendedor (
    nombre_vendedor,
    porcentaje_comision,
    id_region,
    id_supervisor
)
VALUES                ('Nancy Gil de la Peña', 4.00, 3, 2);

INSERT  INTO Vendedor (
    nombre_vendedor,
    porcentaje_comision,
    id_region,
    id_supervisor
)
VALUES                ('Robert Zárate Carrillo', 5.50, 4, 3);


GO
INSERT  INTO Forma_Pago (
    descripcion
)
VALUES                  ('Efectivo');

INSERT  INTO Forma_Pago (
    descripcion
)
VALUES                  ('Cheque');

INSERT  INTO Forma_Pago (
    descripcion
)
VALUES                  ('Tarjeta de crédito');


GO
INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Aceite');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Bebidas');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Carne enlatada');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Condimentos');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Dulces');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Frutas secas');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Frutas y vegetales');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Granos');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Mermeladas y jaleas');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Pasta');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Productos horneados');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Productos lácteos');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Salsas');

INSERT  INTO Categoria (
    nombre_categoria
)
VALUES                 ('Sopas');


GO
INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Aceite de oliva', 298.90, 1);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Almejas', 135.10, 14);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Almendras', 140.00, 6);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Arroz de grano largo', 98.00, 8);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Bolillos', 140.00, 11);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Café', 644.00, 2);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Carne de cangrejo', 257.60, 3);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Cerveza', 196.00, 2);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Chocolate', 178.50, 5);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Ciruelas secas', 49.00, 6);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Condimento cajún', 308.00, 4);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Cóctel de frutas', 546.00, 7);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Galletas de chocolate', 128.80, 11);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Jalea de fresa', 350.00, 9);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Jarabe', 140.00, 4);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Manzanas secas', 742.00, 6);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Mermelada de zarzamora', 1134.00, 9);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Mozzarella', 487.20, 12);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Pasta penne', 532.00, 10);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Peras secas', 420.00, 6);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Ravioli', 273.00, 10);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Salsa curry', 560.00, 13);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Té chai', 252.00, 2);

INSERT  INTO Producto (
    nombre_producto,
    precio_unitario,
    id_categoria
)
VALUES                ('Té verde', 41.86, 2);


GO
INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1001, '2018-01-27', 2, 6, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1002, '2018-01-27', 2, 6, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1003, '2018-01-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1004, '2018-01-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1005, '2018-01-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1006, '2018-01-12', 13, 6, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1007, '2018-01-12', 13, 6, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1008, '2018-01-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1009, '2018-01-04', 6, 2, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1010, '2018-01-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1011, '2018-01-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1012, '2018-01-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1013, '2018-01-28', 3, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1014, '2018-01-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1015, '2018-01-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1016, '2018-01-07', 8, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1017, '2018-01-10', 11, 4, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1018, '2018-01-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1019, '2018-01-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1020, '2018-01-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1021, '2018-01-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1022, '2018-01-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1023, '2018-01-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1024, '2018-01-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1025, '2018-01-28', 3, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1026, '2018-01-28', 3, 1, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1027, '2018-01-09', 10, 8, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1028, '2018-01-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1029, '2018-01-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1030, '2018-02-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1031, '2018-02-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1032, '2018-02-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1033, '2018-02-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1034, '2018-02-28', 3, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1035, '2018-02-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1036, '2018-02-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1038, '2018-02-10', 11, 4, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1039, '2018-02-11', 12, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1040, '2018-02-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1041, '2018-02-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1042, '2018-02-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1043, '2018-02-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1044, '2018-02-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1045, '2018-02-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1046, '2018-02-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1047, '2018-03-01', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1048, '2018-02-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1049, '2018-02-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1050, '2018-02-04', 6, 2, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1051, '2018-02-03', 4, 6, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1052, '2018-03-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1053, '2018-03-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1054, '2018-03-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1055, '2018-03-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1056, '2018-03-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1057, '2018-03-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1058, '2018-03-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1059, '2018-03-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1060, '2018-03-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1061, '2018-03-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1062, '2018-03-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1064, '2018-03-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1065, '2018-03-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1067, '2018-03-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1070, '2018-03-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1071, '2018-03-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1075, '2018-03-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1077, '2018-03-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1078, '2018-03-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1079, '2018-03-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1080, '2018-03-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1081, '2018-04-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1082, '2018-04-12', 13, 6, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1083, '2018-04-12', 13, 6, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1084, '2018-04-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1085, '2018-04-04', 6, 2, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1086, '2018-04-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1087, '2018-04-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1088, '2018-04-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1089, '2018-04-28', 3, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1090, '2018-04-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1091, '2018-04-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1092, '2018-04-07', 8, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1093, '2018-04-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1094, '2018-04-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1095, '2018-04-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1096, '2018-04-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1097, '2018-04-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1098, '2018-04-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1099, '2018-05-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1100, '2018-05-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1101, '2018-05-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1102, '2018-05-28', 3, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1103, '2018-05-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1104, '2018-05-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1105, '2018-05-07', 8, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1106, '2018-05-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1107, '2018-05-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1108, '2018-05-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1109, '2018-05-11', 12, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1110, '2018-05-11', 12, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1111, '2018-05-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1112, '2018-05-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1113, '2018-05-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1114, '2018-05-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1115, '2018-05-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1116, '2018-05-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1117, '2018-05-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1118, '2018-05-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1119, '2018-05-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1120, '2018-05-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1121, '2018-05-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1122, '2018-05-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1123, '2018-05-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1124, '2018-05-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1125, '2018-05-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1126, '2018-05-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1128, '2018-05-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1129, '2018-05-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1131, '2018-05-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1134, '2018-05-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1135, '2018-05-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1138, '2018-06-07', 8, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1139, '2018-06-10', 11, 4, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1140, '2018-06-10', 11, 4, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1141, '2018-06-10', 11, 4, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1142, '2018-06-11', 12, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1143, '2018-06-11', 12, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1144, '2018-06-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1145, '2018-06-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1146, '2018-06-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1147, '2018-06-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1148, '2018-06-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1149, '2018-06-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1150, '2018-06-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1151, '2018-06-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1152, '2018-06-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1153, '2018-06-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1154, '2018-06-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1155, '2018-06-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1156, '2018-06-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1157, '2018-06-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1158, '2018-06-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1159, '2018-06-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1161, '2018-06-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1162, '2018-06-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1164, '2018-06-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1167, '2018-06-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1168, '2018-06-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1172, '2018-06-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1174, '2018-06-10', 11, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1175, '2018-06-11', 12, 1, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1176, '2018-06-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1177, '2018-06-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1178, '2018-06-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1179, '2018-06-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1180, '2018-06-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1181, '2018-06-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1182, '2018-06-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1183, '2018-06-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1184, '2018-06-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1185, '2018-06-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1186, '2018-06-04', 6, 2, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1187, '2018-06-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1188, '2018-07-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1189, '2018-07-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1190, '2018-07-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1191, '2018-07-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1192, '2018-07-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1193, '2018-07-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1194, '2018-07-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1195, '2018-07-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1196, '2018-07-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1197, '2018-07-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1198, '2018-07-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1199, '2018-07-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1200, '2018-07-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1201, '2018-07-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1203, '2018-07-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1204, '2018-07-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1206, '2018-07-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1209, '2018-07-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1210, '2018-07-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1214, '2018-07-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1216, '2018-07-10', 11, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1217, '2018-07-11', 12, 1, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1218, '2018-07-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1219, '2018-07-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1220, '2018-07-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1221, '2018-07-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1222, '2018-08-28', 3, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1223, '2018-08-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1224, '2018-08-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1225, '2018-08-07', 8, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1226, '2018-08-10', 11, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1227, '2018-08-10', 11, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1228, '2018-08-10', 11, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1229, '2018-08-11', 12, 1, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1230, '2018-08-11', 12, 1, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1231, '2018-08-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1232, '2018-08-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1233, '2018-08-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1234, '2018-08-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1235, '2018-08-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1236, '2018-08-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1237, '2018-08-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1238, '2018-08-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1239, '2018-08-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1240, '2018-08-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1241, '2018-08-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1242, '2018-08-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1243, '2018-08-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1244, '2018-08-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1245, '2018-08-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1246, '2018-08-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1248, '2018-08-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1249, '2018-08-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1250, '2018-09-10', 11, 4, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1251, '2018-09-11', 12, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1252, '2018-09-11', 12, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1253, '2018-09-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1254, '2018-09-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1255, '2018-09-01', 1, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1256, '2018-09-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1257, '2018-09-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1258, '2018-09-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1259, '2018-09-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1260, '2018-09-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1261, '2018-09-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1262, '2018-09-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1263, '2018-09-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1264, '2018-09-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1265, '2018-09-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1266, '2018-09-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1267, '2018-09-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1268, '2018-09-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1270, '2018-09-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1271, '2018-09-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1273, '2018-09-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1276, '2018-09-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1277, '2018-09-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1281, '2018-09-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1282, '2018-10-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1283, '2018-10-28', 3, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1284, '2018-10-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1285, '2018-10-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1286, '2018-10-07', 8, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1287, '2018-10-10', 11, 4, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1288, '2018-10-10', 11, 4, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1289, '2018-10-10', 11, 4, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1290, '2018-10-11', 12, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1291, '2018-10-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1292, '2018-10-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1293, '2018-10-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1294, '2018-10-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1295, '2018-10-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1296, '2018-10-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1297, '2018-10-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1298, '2018-10-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1299, '2018-10-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1300, '2018-10-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1301, '2018-10-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1302, '2018-10-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1303, '2018-10-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1304, '2018-10-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1305, '2018-10-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1306, '2018-10-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1307, '2018-10-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1309, '2018-10-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1310, '2018-10-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1312, '2018-10-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1315, '2018-10-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1316, '2018-10-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1320, '2018-10-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1322, '2018-10-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1323, '2018-10-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1324, '2018-10-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1325, '2018-10-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1326, '2018-10-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1327, '2018-10-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1328, '2018-10-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1329, '2018-11-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1330, '2018-11-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1331, '2018-11-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1332, '2018-11-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1333, '2018-11-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1334, '2018-11-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1335, '2018-11-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1336, '2018-11-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1337, '2018-11-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1338, '2018-11-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1339, '2018-11-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1340, '2018-11-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1341, '2018-11-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1342, '2018-11-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1343, '2018-11-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1344, '2018-11-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1345, '2018-11-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1346, '2018-11-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1347, '2018-11-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1348, '2018-11-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1350, '2018-11-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1351, '2018-11-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1353, '2018-11-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1356, '2018-11-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1357, '2018-11-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1361, '2018-11-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1363, '2018-11-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1364, '2018-11-11', 12, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1365, '2018-11-01', 1, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1366, '2018-11-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1367, '2018-11-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1368, '2018-12-27', 2, 6, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1369, '2018-12-27', 2, 6, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1370, '2018-12-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1371, '2018-12-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1372, '2018-12-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1373, '2018-12-12', 13, 6, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1374, '2018-12-12', 13, 6, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1375, '2018-12-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1376, '2018-12-04', 6, 2, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1377, '2018-12-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1378, '2018-12-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1379, '2018-12-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1380, '2018-12-28', 3, 1, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1381, '2018-12-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1382, '2018-12-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1383, '2018-12-07', 8, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1384, '2018-12-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1385, '2018-12-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1386, '2018-12-10', 11, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1387, '2018-12-11', 12, 1, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1388, '2018-12-11', 12, 1, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1389, '2018-12-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1390, '2018-12-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1391, '2018-12-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1392, '2018-12-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1393, '2018-12-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1394, '2018-12-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1395, '2018-12-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1396, '2018-12-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1397, '2018-12-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1398, '2018-12-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1399, '2018-12-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1400, '2018-12-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1401, '2018-12-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1402, '2018-12-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1403, '2018-12-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1404, '2018-12-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1406, '2018-12-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1407, '2018-12-04', 6, 2, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1409, '2018-12-08', 9, 7, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1412, '2018-12-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1413, '2018-12-03', 4, 6, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1417, '2018-12-10', 11, 4, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1419, '2018-12-10', 11, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1420, '2018-12-11', 12, 1, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1421, '2018-12-01', 1, 7, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1422, '2018-12-28', 3, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1423, '2018-12-09', 10, 8, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1424, '2018-12-06', 7, 5, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1425, '2018-12-08', 9, 7, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1426, '2018-12-25', 14, 4, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1427, '2018-12-26', 15, 1, 1);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1428, '2018-12-29', 5, 3, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1429, '2018-12-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1430, '2018-12-06', 7, 5, 2);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1431, '2018-12-04', 6, 2, 3);

INSERT  INTO Venta (
    folio,
    fecha_orden,
    id_cliente,
    id_vendedor,
    id_forma_pago
)
VALUES             (1432, '2018-12-03', 4, 6, 3);


GO
INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1001, 8, 49);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1002, 10, 47);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1003, 20, 69);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1004, 16, 89);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1005, 10, 11);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1006, 23, 81);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1007, 6, 44);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1008, 13, 38);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1009, 13, 88);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1010, 9, 94);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1011, 2, 91);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1012, 22, 32);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1013, 6, 55);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1014, 9, 47);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1015, 24, 90);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1016, 6, 24);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1017, 14, 34);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1018, 11, 17);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1019, 13, 44);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1020, 10, 81);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1021, 24, 49);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1022, 23, 42);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1023, 6, 58);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1024, 24, 67);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1025, 2, 100);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1026, 7, 63);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1027, 21, 57);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1028, 18, 81);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1029, 8, 71);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1030, 22, 32);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1031, 15, 63);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1032, 22, 30);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1033, 5, 56);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1034, 5, 34);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1035, 5, 63);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1036, 3, 47);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1038, 10, 49);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1039, 22, 72);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1040, 7, 13);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1041, 6, 32);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1042, 2, 27);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1043, 9, 71);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1044, 9, 13);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1045, 11, 98);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1046, 14, 21);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1047, 12, 26);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1048, 20, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1049, 16, 16);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1050, 19, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1051, 24, 75);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1052, 21, 55);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1053, 18, 11);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1054, 8, 53);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1055, 22, 85);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1056, 13, 97);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1057, 5, 46);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1058, 1, 97);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1059, 2, 97);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1060, 7, 65);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1061, 8, 72);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1062, 9, 16);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1064, 17, 77);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1065, 4, 37);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1067, 18, 63);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1070, 15, 48);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1071, 22, 71);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1075, 3, 55);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1077, 10, 21);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1078, 22, 67);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1079, 7, 75);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1080, 6, 17);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1081, 10, 48);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1082, 23, 74);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1083, 6, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1084, 13, 12);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1085, 13, 62);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1086, 9, 35);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1087, 2, 95);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1088, 22, 17);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1089, 6, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1090, 9, 83);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1091, 24, 88);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1092, 6, 59);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1093, 14, 27);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1094, 11, 37);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1095, 13, 75);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1096, 10, 71);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1097, 24, 88);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1098, 23, 55);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1099, 9, 14);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1100, 2, 43);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1101, 22, 63);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1102, 6, 36);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1103, 9, 41);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1104, 24, 35);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1105, 6, 31);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1106, 14, 52);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1107, 11, 30);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1108, 13, 41);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1109, 10, 44);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1110, 24, 77);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1111, 23, 29);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1112, 6, 77);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1113, 24, 73);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1114, 2, 74);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1115, 7, 25);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1116, 21, 82);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1117, 18, 37);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1118, 8, 84);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1119, 22, 73);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1120, 13, 51);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1121, 5, 66);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1122, 1, 36);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1123, 2, 87);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1124, 7, 64);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1125, 8, 21);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1126, 9, 19);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1128, 17, 23);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1129, 4, 72);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1131, 18, 22);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1134, 15, 82);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1135, 22, 98);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1138, 6, 71);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1139, 14, 40);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1140, 11, 80);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1141, 13, 38);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1142, 10, 28);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1143, 24, 60);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1144, 23, 33);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1145, 6, 22);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1146, 24, 51);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1147, 2, 60);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1148, 7, 98);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1149, 21, 27);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1150, 18, 88);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1151, 8, 65);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1152, 22, 38);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1153, 13, 80);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1154, 5, 49);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1155, 1, 90);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1156, 2, 60);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1157, 7, 39);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1158, 8, 79);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1159, 9, 44);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1161, 17, 98);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1162, 4, 61);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1164, 18, 30);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1167, 15, 24);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1168, 22, 28);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1172, 3, 74);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1174, 10, 90);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1175, 22, 27);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1176, 7, 71);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1177, 6, 74);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1178, 2, 76);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1179, 9, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1180, 9, 92);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1181, 11, 93);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1182, 14, 18);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1183, 12, 98);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1184, 20, 46);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1185, 16, 14);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1186, 19, 85);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1187, 24, 88);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1188, 24, 81);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1189, 2, 33);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1190, 7, 47);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1191, 21, 61);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1192, 18, 27);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1193, 8, 84);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1194, 22, 91);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1195, 13, 36);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1196, 5, 34);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1197, 1, 81);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1198, 2, 25);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1199, 7, 12);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1200, 8, 23);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1201, 9, 76);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1203, 17, 55);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1204, 4, 19);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1206, 18, 27);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1209, 15, 99);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1210, 22, 10);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1214, 3, 80);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1216, 10, 27);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1217, 22, 97);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1218, 7, 42);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1219, 6, 24);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1220, 2, 90);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1221, 9, 28);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1222, 6, 28);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1223, 9, 57);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1224, 24, 23);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1225, 6, 86);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1226, 14, 47);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1227, 11, 97);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1228, 13, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1229, 10, 31);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1230, 24, 52);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1231, 23, 91);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1232, 6, 14);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1233, 24, 44);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1234, 2, 97);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1235, 7, 80);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1236, 21, 66);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1237, 18, 32);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1238, 8, 52);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1239, 22, 78);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1240, 13, 54);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1241, 5, 55);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1242, 1, 60);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1243, 2, 19);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1244, 7, 66);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1245, 8, 42);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1246, 9, 72);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1248, 17, 32);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1249, 4, 76);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1250, 13, 83);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1251, 10, 91);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1252, 24, 64);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1253, 23, 58);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1254, 6, 97);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1255, 24, 14);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1256, 2, 68);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1257, 7, 32);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1258, 21, 48);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1259, 18, 57);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1260, 8, 67);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1261, 22, 48);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1262, 13, 77);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1263, 5, 94);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1264, 1, 54);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1265, 2, 43);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1266, 7, 71);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1267, 8, 50);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1268, 9, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1270, 17, 54);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1271, 4, 39);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1273, 18, 63);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1276, 15, 71);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1277, 22, 88);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1281, 3, 59);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1282, 22, 94);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1283, 6, 86);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1284, 9, 61);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1285, 24, 32);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1286, 6, 62);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1287, 14, 60);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1288, 11, 51);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1289, 13, 49);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1290, 10, 20);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1291, 24, 49);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1292, 23, 22);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1293, 6, 73);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1294, 24, 85);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1295, 2, 44);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1296, 7, 24);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1297, 21, 64);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1298, 18, 70);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1299, 8, 98);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1300, 22, 48);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1301, 13, 100);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1302, 5, 90);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1303, 1, 49);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1304, 2, 71);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1305, 7, 10);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1306, 8, 78);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1307, 9, 44);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1309, 17, 82);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1310, 4, 29);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1312, 18, 93);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1315, 15, 11);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1316, 22, 91);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1320, 3, 12);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1322, 10, 78);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1323, 22, 60);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1324, 7, 23);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1325, 6, 34);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1326, 2, 89);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1327, 9, 82);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1328, 9, 43);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1329, 11, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1330, 13, 34);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1331, 10, 42);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1332, 24, 100);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1333, 23, 42);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1334, 6, 16);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1335, 24, 22);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1336, 2, 46);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1337, 7, 100);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1338, 21, 87);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1339, 18, 58);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1340, 8, 85);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1341, 22, 28);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1342, 13, 19);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1343, 5, 99);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1344, 1, 69);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1345, 2, 37);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1346, 7, 64);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1347, 8, 38);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1348, 9, 15);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1350, 17, 52);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1351, 4, 37);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1353, 18, 24);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1356, 15, 36);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1357, 22, 24);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1361, 3, 20);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1363, 10, 11);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1364, 22, 78);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1365, 7, 76);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1366, 6, 57);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1367, 2, 14);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1368, 8, 14);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1369, 10, 70);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1370, 20, 100);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1371, 16, 27);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1372, 10, 70);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1373, 23, 57);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1374, 6, 83);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1375, 13, 76);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1376, 13, 80);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1377, 9, 47);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1378, 2, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1379, 22, 32);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1380, 6, 16);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1381, 9, 41);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1382, 24, 41);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1383, 6, 41);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1384, 14, 94);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1385, 11, 20);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1386, 13, 13);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1387, 10, 74);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1388, 24, 53);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1389, 23, 99);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1390, 6, 89);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1391, 24, 64);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1392, 2, 98);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1393, 7, 86);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1394, 21, 20);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1395, 18, 69);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1396, 8, 68);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1397, 22, 52);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1398, 13, 40);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1399, 5, 100);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1400, 1, 88);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1401, 2, 46);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1402, 7, 93);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1403, 8, 96);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1404, 9, 12);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1406, 17, 38);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1407, 4, 42);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1409, 18, 100);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1412, 15, 89);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1413, 22, 12);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1417, 3, 97);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1419, 10, 53);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1420, 22, 61);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1421, 7, 45);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1422, 6, 43);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1423, 2, 18);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1424, 9, 41);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1425, 9, 19);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1426, 11, 65);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1427, 14, 13);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1428, 12, 54);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1429, 20, 33);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1430, 16, 34);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1431, 19, 59);

INSERT  INTO Detalle_Venta (
    folio,
    id_producto,
    cantidad
)
VALUES                     (1432, 24, 24);
