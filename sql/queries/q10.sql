-- Consulta 10: Transformaciones de texto y cálculo del precio con IVA.
SELECT UPPER(nombre_producto) AS nombre_mayusculas,
       LOWER(nombre_producto) AS nombre_minusculas,
       LEN(nombre_producto) AS largo_texto,
       precio_unitario AS precio_base,
       CAST (precio_unitario * 1.19 AS DECIMAL (10, 2)) AS precio_con_iva
FROM   Producto;
