-- Consulta 07: Productos con precio entre 100 y 300.
SELECT   id_producto,
         nombre_producto,
         precio_unitario
FROM     Producto
WHERE    precio_unitario BETWEEN 100.00 AND 300.00
ORDER BY precio_unitario ASC;
