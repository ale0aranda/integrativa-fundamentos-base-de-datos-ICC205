-- Consulta 02: Productos con precio superior a 250.
SELECT   id_producto,
         nombre_producto,
         precio_unitario
FROM     Producto
WHERE    precio_unitario > 250.00
ORDER BY precio_unitario DESC;
