-- Consulta 06: Ventas realizadas durante el segundo trimestre de 2018.
SELECT folio,
       fecha_orden
FROM   Venta
WHERE  fecha_orden BETWEEN '2018-04-01' AND '2018-06-30';
