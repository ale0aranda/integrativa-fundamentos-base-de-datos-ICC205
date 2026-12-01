-- Consulta 12: Catálogo de productos organizado por categoría.
SELECT   p.nombre_producto,
         c.nombre_categoria,
         p.precio_unitario
FROM     Producto AS p
         INNER JOIN
         Categoria AS c
         ON p.id_categoria = c.id_categoria
ORDER BY c.nombre_categoria ASC, p.nombre_producto ASC;
