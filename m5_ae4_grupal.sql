CREATE DATABASE IF NOT EXISTS m5_ae4_grupal;
USE m5_ae4_grupal;

CREATE TABLE Clientes
(
  id_cliente        INT          NOT NULL AUTO_INCREMENT,
  nombre_cliente    VARCHAR(100) NOT NULL,
  correo_cliente    VARCHAR(100) NOT NULL,
  telefono_cliente  VARCHAR(15)  NOT NULL,
  direccion_cliente VARCHAR(255) NOT NULL,
  PRIMARY KEY (id_cliente)
);

CREATE TABLE Detalle_pedido
(
  id_detalle     INT           NOT NULL AUTO_INCREMENT,
  id_pedido      INT           NOT NULL, 
  id_libro       INT           NOT NULL, 
  cantidad_libro INT           NOT NULL,
  precio_libro   DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id_detalle)
);

CREATE TABLE Libros
(
  id_libro            INT           NOT NULL AUTO_INCREMENT,
  tittulo_libro       VARCHAR(255)  NOT NULL,
  autor_libro         VARCHAR(100)  NOT NULL,
  precio_libro        DECIMAL(10,2) NOT NULL,
  cantidad_disponible INT           NOT NULL,
  categoria_libro     VARCHAR(50)   NOT NULL,
  PRIMARY KEY (id_libro)
);

CREATE TABLE Pedidos
(
  id_pedido     INT           NOT NULL AUTO_INCREMENT,
  id_cliente    INT           NOT NULL,
  fecha_pedido  DATE          NOT NULL,
  total_pedido  DECIMAL(10,2) NOT NULL,
  estado_pedido VARCHAR(50)   NOT NULL,
  PRIMARY KEY (id_pedido)
);

CREATE TABLE Pagos
(
  id_pago     INT           NOT NULL AUTO_INCREMENT,
  id_pedido   INT           NOT NULL,
  fecha_pago  DATE          NOT NULL,
  monto_pago  DECIMAL(10,2) NOT NULL,
  metodo_pago VARCHAR(50)    NOT NULL,
  PRIMARY KEY (id_pago)
);

ALTER TABLE Pedidos
  ADD CONSTRAINT FK_Clientes_TO_Pedidos
    FOREIGN KEY (id_cliente)
    REFERENCES Clientes (id_cliente);

ALTER TABLE Detalle_pedido
  ADD CONSTRAINT FK_Pedidos_TO_Detalle_pedido
    FOREIGN KEY (id_pedido)
    REFERENCES Pedidos (id_pedido);

ALTER TABLE Detalle_pedido
  ADD CONSTRAINT FK_Libros_TO_Detalle_pedido
    FOREIGN KEY (id_libro)
    REFERENCES Libros (id_libro);

ALTER TABLE Pagos
  ADD CONSTRAINT FK_Pedidos_TO_Pagos
    FOREIGN KEY (id_pedido)
    REFERENCES Pedidos (id_pedido);

-- Datos
INSERT INTO clientes VALUES
(1, 'Ana Martínez', '5551234567', 'ana@mail', 'Calle 123'),
(2, 'Luis Rodríguez', '5559876543', 'luis@mail', 'Calle 456'),
(3, 'Marta López', '5556789123', 'marta@mail', 'Calle 789');

INSERT INTO Libros VALUES
(1, 'Cien Años de Soledad', 'Gabriel García Márquez', 20.00, 10, 'Ficción'),
(2, '1984', 'George Orwell', 15.00, 5, 'Ciencia Ficción'),
(3, 'El Principito', 'Antoine de Saint-Exupéry', 10.00, 8, 'Infantil');

INSERT INTO Pedidos VALUES
(1, 1, '2025-03-01', 50.00, 'confirmado'),
(2, 2, '2025-03-05', 30.00, 'pendiente'),
(3, 3, '2025-03-10', 20.00, 'confirmado');

INSERT INTO Detalle_pedido VALUES
(1, 1, 1, 2, 20.00),
(2, 1, 2, 1, 15.00),
(3, 2, 2, 2, 15.00),
(4, 3, 3, 2, 10.00);

INSERT INTO Pagos VALUES
(1, 1, '2025-03-02', 50.00, 'tarjeta'),
(2, 3, '2025-03-11', 20.00, 'efectivo');


-- El campo telefono_cliente debe permitir solo valores numéricos de 10 dígitos.
ALTER TABLE Clientes
  MODIFY telefono_cliente VARCHAR(10) NOT NULL;

-- El campo correo_cliente debe ser único y no puede ser nulo.
ALTER TABLE Clientes
  ADD CONSTRAINT UC_Correo_Cliente UNIQUE (correo_cliente);

-- El campo cantidad_disponible en la tabla Libros no puede ser negativo.
ALTER TABLE Libros
  ADD CONSTRAINT CHK_Cantidad_Disponible CHECK (cantidad_disponible >= 0);

-- Los campos id_pedido, id_cliente y id_libro deben ser obligatorios.
ALTER TABLE Pedidos
  MODIFY id_cliente INT NOT NULL;
ALTER TABLE Pedidos
  MODIFY id_pedido INT NOT NULL;
ALTER TABLE Detalle_pedido
  MODIFY id_libro INT NOT NULL;

-- Cada pedido debe estar asociado a un solo cliente y cada detalle de pedido debe referirse a un solo libro.
ALTER TABLE Pedidos
  ADD CONSTRAINT UC_Pedido_Cliente UNIQUE (id_pedido, id_cliente);
ALTER TABLE Detalle_pedido
  ADD CONSTRAINT UC_Detalle_Pedido UNIQUE (id_pedido, id_libro);

-- Cambiar el tipo de dato de telefono_cliente a VARCHAR(20) para permitir más flexibilidad en la entrada de números internacionales.
ALTER TABLE Clientes
  MODIFY telefono_cliente VARCHAR(20) NOT NULL; 

-- Actualizar la tabla Pagos para incluir un nuevo campo fecha_confirmacion que registre cuándo se confirma el pago.
ALTER TABLE Pagos
  ADD fecha_confirmacion DATE AFTER fecha_pago;

-- Eliminar la tabla Detalles_Pedido y sus registros cuando se haya confirmado la entrega de todos los libros de un pedido.
DROP TABLE IF EXISTS Detalle_pedido;

-- Después de realizar los cambios en la estructura de la base de datos, eliminar la tabla Pagos.
DROP TABLE IF EXISTS Pagos;

-- Truncar la tabla Pedidos para eliminar todos los registros de pedidos. Asegurarse de que esto no afecte la integridad referencial.
TRUNCATE TABLE Pedidos;


