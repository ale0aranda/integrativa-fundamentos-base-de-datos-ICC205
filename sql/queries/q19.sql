-- Consulta 19: Operaciones, ventas y comisiones por supervisor.
SELECT   s.nombre_supervisor,
         COUNT(DISTINCT v.folio) AS operaciones_concretadas,
         SUM(dv.cantidad * p.precio_unitario) AS total_ventas,
         CAST (SUM((dv.cantidad * p.precio_unitario) * (ven.porcentaje_comision / 100.0)) AS DECIMAL (10, 2)) AS total_comisiones
FROM     Supervisor AS s
         INNER JOIN
         Vendedor AS ven
         ON s.id_supervisor = ven.id_supervisor
         INNER JOIN
         Venta AS v
         ON ven.id_vendedor = v.id_vendedor
         INNER JOIN
         Detalle_Venta AS dv
         ON v.folio = dv.folio
         INNER JOIN
         Producto AS p
         ON dv.id_producto = p.id_producto
GROUP BY s.nombre_supervisor
ORDER BY total_ventas DESC;
