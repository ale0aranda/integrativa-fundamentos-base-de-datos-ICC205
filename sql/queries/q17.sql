-- Consulta 17: Compras y facturación agrupadas por ciudad y estado.
SELECT   ciu.nombre_ciudad,
         e.nombre_estado,
         COUNT(DISTINCT v.folio) AS cantidad_compras,
         SUM(dv.cantidad * p.precio_unitario) AS total_facturado
FROM     Venta AS v
         INNER JOIN
         Cliente AS c
         ON v.id_cliente = c.id_cliente
         INNER JOIN
         Ciudad AS ciu
         ON c.id_ciudad = ciu.id_ciudad
         INNER JOIN
         Estado AS e
         ON ciu.id_estado = e.id_estado
         INNER JOIN
         Detalle_Venta AS dv
         ON v.folio = dv.folio
         INNER JOIN
         Producto AS p
         ON dv.id_producto = p.id_producto
GROUP BY ciu.nombre_ciudad, e.nombre_estado
ORDER BY cantidad_compras DESC;
