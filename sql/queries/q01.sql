-- Consulta 01: Catálogo de productos ordenado por nombre.
SELECT   id_producto,
         nombre_producto,
         precio_unitario
FROM     Producto
ORDER BY nombre_producto ASC;
