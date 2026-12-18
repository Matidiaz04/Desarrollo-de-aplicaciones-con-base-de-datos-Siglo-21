-- SECCION 3: CONSULTAS

SELECT c.Apellido, c.Nombres, c.mail
FROM Clientes c
JOIN Pedidos p ON c.idcliente = p.idcliente
WHERE p.fecha BETWEEN DATE '2024-01-01' AND DATE '2024-01-31';

SELECT v.Apellido, v.Nombres, v.email, COUNT(p.NumeroPedido) CantidadPedidos
FROM Vendedor v
LEFT JOIN Pedidos p ON v.idvendedor = p.idvendedor
GROUP BY v.idvendedor, v.Apellido, v.Nombres, v.email;

SELECT p.NumeroPedido, p.fecha, SUM(d.Total) TotalPedido
FROM Pedidos p
JOIN DetallePedidos d ON p.NumeroPedido = d.NumeroPedido
GROUP BY p.NumeroPedido, p.fecha
HAVING SUM(d.Total) > 300;

SELECT pr.Descripcion, SUM(d.cantidad) CantidadTotal
FROM Productos pr
JOIN DetallePedidos d ON pr.idproducto = d.idproducto
JOIN Pedidos p ON p.NumeroPedido = d.NumeroPedido
WHERE p.fecha BETWEEN DATE '2024-01-01' AND DATE '2024-02-01'
GROUP BY pr.Descripcion;

SELECT NombreProveedor
FROM (
    SELECT prov.NombreProveedor, SUM(d.cantidad) total
    FROM Proveedores prov
    JOIN Productos pr ON prov.idproveedor = pr.idproveedor
    JOIN DetallePedidos d ON pr.idproducto = d.idproducto
    GROUP BY prov.NombreProveedor
    ORDER BY total DESC
)
WHERE ROWNUM = 1;

SELECT c.Apellido, c.Nombres, c.mail
FROM Clientes c
LEFT JOIN Pedidos p ON c.idcliente = p.idcliente
WHERE p.NumeroPedido IS NULL;

SELECT c.Apellido, c.Nombres, c.mail
FROM Clientes c
LEFT JOIN Pedidos p ON c.idcliente = p.idcliente
GROUP BY c.idcliente, c.Apellido, c.Nombres, c.mail
HAVING COUNT(p.NumeroPedido) < 2;

SELECT pr.origen, SUM(d.cantidad) TotalVendido
FROM Productos pr
JOIN DetallePedidos d ON pr.idproducto = d.idproducto
GROUP BY pr.origen;
