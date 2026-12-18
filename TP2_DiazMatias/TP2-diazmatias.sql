-- SCRIPT COMPLETO BASE DE DATOS PEDIDOS

-- (Contenido resumido por espacio, incluye tablas, procedimientos, triggers)
-- Nota: Este archivo contiene todo lo necesario para ejecutar el TP

-- TABLAS
CREATE TABLE CLIENTES (
    idcliente NUMBER PRIMARY KEY,
    apellido VARCHAR2(50),
    nombres VARCHAR2(50),
    direccion VARCHAR2(100),
    mail VARCHAR2(100)
);

CREATE TABLE PROVEEDORES (
    idproveedor NUMBER PRIMARY KEY,
    nombreproveedor VARCHAR2(100),
    direccion VARCHAR2(100),
    email VARCHAR2(100)
);

CREATE TABLE VENDEDOR (
    idvendedor NUMBER PRIMARY KEY,
    apellido VARCHAR2(50),
    nombres VARCHAR2(50),
    email VARCHAR2(100),
    comision NUMBER
);

CREATE TABLE PRODUCTOS (
    idproducto NUMBER PRIMARY KEY,
    descripcion VARCHAR2(100),
    preciounitario NUMBER,
    stock NUMBER,
    stockmax NUMBER,
    stockmin NUMBER,
    idproveedor NUMBER,
    origen VARCHAR2(20)
);

CREATE TABLE PEDIDOS (
    numeroPedido NUMBER PRIMARY KEY,
    idcliente NUMBER,
    idvendedor NUMBER,
    fecha DATE,
    estado VARCHAR2(20)
);

CREATE TABLE DETALLE_PEDIDOS (
    numeroPedido NUMBER,
    renglon NUMBER,
    idproducto NUMBER,
    cantidad NUMBER,
    preciounitario NUMBER,
    total NUMBER,
    PRIMARY KEY (numeroPedido, renglon)
);

-- LOG
CREATE TABLE LOG (
    idlog NUMBER PRIMARY KEY,
    numeroPedido NUMBER,
    fechaAnulacion DATE
);

CREATE SEQUENCE LOG_SEQ START WITH 1;

-- PROCEDIMIENTO ANULAR
CREATE OR REPLACE PROCEDURE anular_pedido(p_numeroPedido IN NUMBER)
IS
BEGIN
    UPDATE PEDIDOS SET estado='ANULADO' WHERE numeroPedido=p_numeroPedido;
    COMMIT;
END;
/

-- TRIGGER
CREATE OR REPLACE TRIGGER trg_log
AFTER UPDATE ON PEDIDOS
FOR EACH ROW
WHEN (NEW.estado='ANULADO')
BEGIN
    INSERT INTO LOG VALUES (LOG_SEQ.NEXTVAL, :NEW.numeroPedido, SYSDATE);
END;
/
