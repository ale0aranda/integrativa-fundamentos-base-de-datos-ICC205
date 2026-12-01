-- Consulta 18: Ventas y comisiones por vendedor en Bajío y Norte.
SELECT   ven.nombre_vendedor,
         r.nombre_region,
         ven.porcentaje_comision,
         SUM(dv.cantidad * p.precio_unitario) AS monto_vendido,
         CAST (SUM(dv.cantidad * p.precio_unitario) * (ven.porcentaje_comision / 100.0) AS DECIMAL (10, 2)) AS comisiones_ganadas
FROM     Venta AS v
         INNER JOIN
         Vendedor AS ven
         ON v.id_vendedor = ven.id_vendedor
         INNER JOIN
         Region AS r
         ON ven.id_region = r.id_region
         INNER JOIN
         Detalle_Venta AS dv
         ON v.folio = dv.folio
         INNER JOIN
         Producto AS p
         ON dv.id_producto = p.id_producto
WHERE    r.nombre_region IN ('Bajío', 'Norte')
         AND YEAR(v.fecha_orden) = 2018
GROUP BY ven.nombre_vendedor, r.nombre_region, ven.porcentaje_comision
ORDER BY comisiones_ganadas DESC;
