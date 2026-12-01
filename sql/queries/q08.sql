-- Consulta 08: Clientes cuyo nombre comienza con E y contiene Empresa.
SELECT id_cliente,
       nombre_cliente
FROM   Cliente
WHERE  nombre_cliente LIKE 'E%'
       AND nombre_cliente LIKE '%Empresa%';
