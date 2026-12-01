-- Consulta 20: Productos con mayor y menor recaudación en 2018.
SELECT *
FROM   (SELECT   TOP 1 'Producto Estrella' AS tipo,
                       p.nombre_producto,
                       c.nombre_categoria,
                       SUM(dv.cantidad) AS unidades_vendidas,
                       SUM(dv.cantidad * p.precio_unitario) AS recaudacion_total
        FROM     Producto AS p
                 INNER JOIN
                 Categoria AS c
                 ON p.id_categoria = c.id_categoria
                 INNER JOIN
                 Detalle_Venta AS dv
                 ON p.id_producto = dv.id_producto
                 INNER JOIN
                 Venta AS v
                 ON dv.folio = v.folio
        WHERE    YEAR(v.fecha_orden) = 2018
        GROUP BY p.nombre_producto, c.nombre_categoria
        ORDER BY recaudacion_total DESC) AS Estrella
UNION ALL
SELECT *
FROM   (SELECT   TOP 1 'Peor Producto' AS tipo,
                       p.nombre_producto,
                       c.nombre_categoria,
                       SUM(dv.cantidad) AS unidades_vendidas,
                       SUM(dv.cantidad * p.precio_unitario) AS recaudacion_total
        FROM     Producto AS p
                 INNER JOIN
                 Categoria AS c
                 ON p.id_categoria = c.id_categoria
                 INNER JOIN
                 Detalle_Venta AS dv
                 ON p.id_producto = dv.id_producto
                 INNER JOIN
                 Venta AS v
                 ON dv.folio = v.folio
        WHERE    YEAR(v.fecha_orden) = 2018
        GROUP BY p.nombre_producto, c.nombre_categoria
        ORDER BY recaudacion_total ASC) AS Critico;
