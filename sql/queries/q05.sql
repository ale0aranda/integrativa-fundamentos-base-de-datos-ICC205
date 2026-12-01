-- Consulta 05: Ventas pagadas con cheque o efectivo.
SELECT v.folio,
       v.fecha_orden,
       v.id_forma_pago
FROM   Venta AS v
       INNER JOIN
       Forma_Pago AS fp
       ON v.id_forma_pago = fp.id_forma_pago
WHERE  fp.descripcion IN ('Cheque', 'Efectivo');
