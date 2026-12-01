-- Consulta 09: Ventas de septiembre de 2018.
SELECT folio,
       fecha_orden
FROM   Venta
WHERE  YEAR(fecha_orden) = 2018
       AND MONTH(fecha_orden) = 9;
