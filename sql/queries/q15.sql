-- Consulta 15: Volumen de transacciones y recaudación por forma de pago.
SELECT   fp.descripcion AS forma_pago,
         COUNT(DISTINCT v.folio) AS volumen_transacciones,
         SUM(dv.cantidad * p.precio_unitario) AS monto_recaudado
FROM     Venta AS v
         INNER JOIN
         Forma_Pago AS fp
         ON v.id_forma_pago = fp.id_forma_pago
         INNER JOIN
         Detalle_Venta AS dv
         ON v.folio = dv.folio
         INNER JOIN
         Producto AS p
         ON dv.id_producto = p.id_producto
WHERE    YEAR(v.fecha_orden) = 2018
GROUP BY fp.descripcion
ORDER BY monto_recaudado DESC;
