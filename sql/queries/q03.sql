-- Consulta 03: Ventas del vendedor 1 durante el primer semestre de 2018.
SELECT v.folio,
       v.fecha_orden,
       c.nombre_cliente,
       ven.nombre_vendedor
FROM   Venta AS v
       INNER JOIN
       Cliente AS c
       ON v.id_cliente = c.id_cliente
       INNER JOIN
       Vendedor AS ven
       ON v.id_vendedor = ven.id_vendedor
WHERE  v.fecha_orden BETWEEN '2018-01-01' AND '2018-06-30'
       AND v.id_vendedor = 1;
