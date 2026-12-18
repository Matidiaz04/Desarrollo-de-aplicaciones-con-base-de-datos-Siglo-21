-- SECCION 1: CREACION TABLAS

CREATE TABLE Clientes (
    idcliente NUMBER PRIMARY KEY,
    Apellido VARCHAR2(50) NOT NULL,
    Nombres VARCHAR2(50) NOT NULL,
    Direccion VARCHAR2(100),
    mail VARCHAR2(100)
);

CREATE TABLE Proveedores (
    idproveedor NUMBER PRIMARY KEY,
    NombreProveedor VARCHAR2(100) NOT NULL,
    Direccion VARCHAR2(100),
    email VARCHAR2(100)
);

CREATE TABLE Vendedor (
    idvendedor NUMBER PRIMARY KEY,
    Apellido VARCHAR2(50) NOT NULL,
    Nombres VARCHAR2(50) NOT NULL,
    email VARCHAR2(100),
    comision NUMBER(5,2)
);

CREATE TABLE Productos (
    idproducto NUMBER PRIMARY KEY,
    Descripcion VARCHAR2(100) NOT NULL,
    PrecioUnitario NUMBER(10,2) NOT NULL,
    Stock NUMBER NOT NULL,
    StockMax NUMBER,
    StockMin NUMBER,
    idproveedor NUMBER,
    origen VARCHAR2(50),
    CONSTRAINT fk_proveedor FOREIGN KEY (idproveedor)
    REFERENCES Proveedores(idproveedor)
);

CREATE TABLE Pedidos (
    NumeroPedido NUMBER PRIMARY KEY,
    idcliente NUMBER,
    idvendedor NUMBER,
    fecha DATE,
    Estado VARCHAR2(20),
    CONSTRAINT fk_cliente FOREIGN KEY (idcliente)
    REFERENCES Clientes(idcliente),
    CONSTRAINT fk_vendedor FOREIGN KEY (idvendedor)
    REFERENCES Vendedor(idvendedor)
);

CREATE TABLE DetallePedidos (
    NumeroPedido NUMBER,
    renglon NUMBER,
    idproducto NUMBER,
    cantidad NUMBER,
    PrecioUnitario NUMBER(10,2),
    Total NUMBER(10,2),
    CONSTRAINT pk_detalle PRIMARY KEY (NumeroPedido, renglon),
    CONSTRAINT fk_pedido FOREIGN KEY (NumeroPedido)
    REFERENCES Pedidos(NumeroPedido),
    CONSTRAINT fk_producto FOREIGN KEY (idproducto)
    REFERENCES Productos(idproducto)
);
