-- Consulta 04: Ciudades pertenecientes a los estados 1 y 4.
SELECT id_ciudad,
       nombre_ciudad,
       id_estado
FROM   Ciudad
WHERE  id_estado IN (1, 4);
