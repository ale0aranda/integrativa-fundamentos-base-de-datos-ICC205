-- Consulta 16: Estadísticas de precios agrupadas por categoría.
SELECT   c.nombre_categoria,
         CAST (AVG(p.precio_unitario) AS DECIMAL (10, 2)) AS precio_promedio,
         MIN(p.precio_unitario) AS precio_mas_barato,
         MAX(p.precio_unitario) AS precio_mas_costoso
FROM     Categoria AS c
         INNER JOIN
         Producto AS p
         ON c.id_categoria = p.id_categoria
GROUP BY c.nombre_categoria;
