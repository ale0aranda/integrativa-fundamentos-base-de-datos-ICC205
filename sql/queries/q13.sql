-- Consulta 13: Ventas de clientes en ciudades terminadas en o o a.
SELECT v.folio,
       v.fecha_orden,
       c.nombre_cliente
FROM   Venta AS v
       INNER JOIN
       Cliente AS c
       ON v.id_cliente = c.id_cliente
       INNER JOIN
       Ciudad AS ciu
       ON c.id_ciudad = ciu.id_ciudad
WHERE  (ciu.nombre_ciudad LIKE '%o'
        OR ciu.nombre_ciudad LIKE '%a');
