-- Consulta 11: Detalles con cantidad mayor que diez y cálculo de descuento.
SELECT dv.folio,
       p.nombre_producto,
       dv.cantidad,
       (dv.cantidad * p.precio_unitario) AS subtotal,
       CAST ((dv.cantidad * p.precio_unitario) * 0.05 AS DECIMAL (10, 2)) AS descuento_especial,
       CAST ((dv.cantidad * p.precio_unitario) * 0.95 AS DECIMAL (10, 2)) AS total_con_descuento
FROM   Detalle_Venta AS dv
       INNER JOIN
       Producto AS p
       ON dv.id_producto = p.id_producto
WHERE  dv.cantidad > 10;
