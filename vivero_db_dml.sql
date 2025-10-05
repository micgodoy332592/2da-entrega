USE vivero_db;
INSERT INTO Cliente (nombre, apellido, dni, email)
VALUES ('Ana', 'Perez', '30123456', 'ana.perez@email.com');

INSERT INTO Producto (nombre, tipo, precio, stock)
VALUES
    ('Rosa Híbrida', 'Flor', 1500.00, 50),
    ('Tierra Fértil 10kg', 'Sustrato', 2500.50, 120);

INSERT INTO Venta (fecha, id_cliente, total_venta)
VALUES (NOW(), 1, 5500.50);

INSERT INTO Detalle_Venta (id_venta, id_producto, cantidad, precio_unitario, subtotal)
VALUES
    (1, 1, 2, 1500.00, 3000.00),
    (1, 2, 1, 2500.50, 2500.50);

SELECT 
    nombre, 
    stock, 
    (stock * precio) AS valor_inventario_producto
FROM Producto
ORDER BY valor_inventario_producto DESC;

SELECT
    V.id_venta,
    C.nombre AS nombre_cliente,
    V.fecha,
    V.total_venta
FROM Venta V
INNER JOIN Cliente C ON V.id_cliente = C.id_cliente
WHERE V.fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
ORDER BY V.total_venta DESC
LIMIT 5;
DELETE FROM Cliente
WHERE dni = '30123456';

DELETE FROM Venta
WHERE id_venta = 1;