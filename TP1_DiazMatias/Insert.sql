-- SECCION 2: INSERTS

INSERT INTO Clientes VALUES (1,'Perez','Juan','Calle 123','juan@mail.com');
INSERT INTO Clientes VALUES (2,'Gomez','Ana','Calle 456','ana@mail.com');
INSERT INTO Clientes VALUES (3,'Lopez','Carlos','Calle 789','carlos@mail.com');
INSERT INTO Clientes VALUES (4,'Martinez','Sofia','Calle 321','sofia@mail.com');
INSERT INTO Clientes VALUES (5,'Diaz','Lucas','Calle 654','lucas@mail.com');

INSERT INTO Proveedores VALUES (1,'Proveedor A','Dir A','a@mail.com');
INSERT INTO Proveedores VALUES (2,'Proveedor B','Dir B','b@mail.com');
INSERT INTO Proveedores VALUES (3,'Proveedor C','Dir C','c@mail.com');

INSERT INTO Vendedor VALUES (1,'Fernandez','Luis','luis@mail.com',10);
INSERT INTO Vendedor VALUES (2,'Ramirez','Marta','marta@mail.com',12);
INSERT INTO Vendedor VALUES (3,'Sosa','Diego','diego@mail.com',8);

INSERT INTO Productos VALUES (1,'Arroz',100,50,100,10,1,'Nacional');
INSERT INTO Productos VALUES (2,'Fideos',120,60,100,10,1,'Nacional');
INSERT INTO Productos VALUES (3,'Aceite',300,40,80,10,2,'Importado');
INSERT INTO Productos VALUES (4,'Azucar',90,70,100,10,2,'Nacional');
INSERT INTO Productos VALUES (5,'Sal',50,80,100,10,3,'Nacional');
INSERT INTO Productos VALUES (6,'Leche',150,30,80,10,3,'Nacional');
INSERT INTO Productos VALUES (7,'Cafe',500,20,50,5,2,'Importado');
INSERT INTO Productos VALUES (8,'Te',200,25,50,5,1,'Importado');
INSERT INTO Productos VALUES (9,'Galletas',180,60,100,10,3,'Nacional');
INSERT INTO Productos VALUES (10,'Harina',110,55,100,10,1,'Nacional');

INSERT INTO Pedidos VALUES (1,1,1,DATE '2024-01-10','Confirmado');
INSERT INTO Pedidos VALUES (2,2,2,DATE '2024-01-12','Confirmado');
INSERT INTO Pedidos VALUES (3,3,1,DATE '2024-01-15','Pendiente');
INSERT INTO Pedidos VALUES (4,1,3,DATE '2024-01-18','Confirmado');
INSERT INTO Pedidos VALUES (5,4,2,DATE '2024-01-20','Confirmado');
INSERT INTO Pedidos VALUES (6,5,1,DATE '2024-01-22','Anulado');
INSERT INTO Pedidos VALUES (7,2,3,DATE '2024-01-25','Confirmado');
INSERT INTO Pedidos VALUES (8,3,2,DATE '2024-01-27','Confirmado');
INSERT INTO Pedidos VALUES (9,4,1,DATE '2024-01-29','Pendiente');
INSERT INTO Pedidos VALUES (10,1,2,DATE '2024-02-01','Confirmado');

INSERT INTO DetallePedidos VALUES (1,1,1,2,100,200);
INSERT INTO DetallePedidos VALUES (1,2,2,1,120,120);
INSERT INTO DetallePedidos VALUES (2,1,3,1,300,300);
INSERT INTO DetallePedidos VALUES (3,1,4,3,90,270);
INSERT INTO DetallePedidos VALUES (4,1,5,2,50,100);
INSERT INTO DetallePedidos VALUES (5,1,6,1,150,150);
INSERT INTO DetallePedidos VALUES (6,1,7,1,500,500);
INSERT INTO DetallePedidos VALUES (7,1,8,2,200,400);
INSERT INTO DetallePedidos VALUES (8,1,9,3,180,540);
INSERT INTO DetallePedidos VALUES (9,1,10,2,110,220);
INSERT INTO DetallePedidos VALUES (10,1,1,1,100,100);
