-- Consulta 14: Vendedores, regiones y supervisores.
SELECT UPPER(ven.nombre_vendedor) AS vendedor,
       r.nombre_region AS region,
       s.nombre_supervisor AS supervisor
FROM   Vendedor AS ven
       INNER JOIN
       Region AS r
       ON ven.id_region = r.id_region
       INNER JOIN
       Supervisor AS s
       ON ven.id_supervisor = s.id_supervisor;
