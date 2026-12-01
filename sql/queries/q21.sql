-- Consulta 21: Facturación y comisiones agrupadas por mes en 2018.
SELECT   MONTH(v.fecha_orden) AS mes,
         COUNT(DISTINCT v.folio) AS cantidad_ventas,
         SUM(dv.cantidad * p.precio_unitario) AS facturacion_total,
         CAST (SUM((dv.cantidad * p.precio_unitario) * (ven.porcentaje_comision / 100.0)) AS DECIMAL (10, 2)) AS comisiones_a_pagar
FROM     Venta AS v
         INNER JOIN
         Vendedor AS ven
         ON v.id_vendedor = ven.id_vendedor
         INNER JOIN
         Detalle_Venta AS dv
         ON v.folio = dv.folio
         INNER JOIN
         Producto AS p
         ON dv.id_producto = p.id_producto
WHERE    YEAR(v.fecha_orden) = 2018
GROUP BY MONTH(v.fecha_orden)
ORDER BY mes ASC;
