# Consultas SQL

Este directorio contiene el script de instalación y las 21 consultas analíticas del proyecto. Los archivos `q01.sql` a `q21.sql` son consultas independientes; ejecuta cada una después de seleccionar la base `DB_Vtas_Pacifico_GrupoG05`.

## Requisitos y ejecución

1. Utiliza Microsoft SQL Server y una herramienta compatible con T-SQL y el separador de lotes `GO`.
2. Ejecuta [`setup.sql`](setup.sql) una sola vez para crear el esquema y cargar los datos.
3. Selecciona `DB_Vtas_Pacifico_GrupoG05` en la herramienta SQL.
4. Abre y ejecuta el archivo de la consulta que necesites.

El script crea la base si no existe, pero no comprueba si las tablas ya fueron creadas. Por eso, la instalación debe realizarse en una base vacía y no repetirse sobre una instalación existente.

## Índice

| Archivo | Propósito |
| --- | --- |
| [`q01.sql`](queries/q01.sql) | Catálogo de productos ordenado por nombre |
| [`q02.sql`](queries/q02.sql) | Productos con precio superior a 250 |
| [`q03.sql`](queries/q03.sql) | Ventas del vendedor 1 durante el primer semestre de 2018 |
| [`q04.sql`](queries/q04.sql) | Ciudades de los estados 1 y 4 |
| [`q05.sql`](queries/q05.sql) | Ventas pagadas con cheque o efectivo |
| [`q06.sql`](queries/q06.sql) | Ventas del segundo trimestre de 2018 |
| [`q07.sql`](queries/q07.sql) | Productos con precios entre 100 y 300 |
| [`q08.sql`](queries/q08.sql) | Clientes con nombre comercial específico |
| [`q09.sql`](queries/q09.sql) | Ventas de septiembre de 2018 |
| [`q10.sql`](queries/q10.sql) | Transformaciones de nombres y cálculo de IVA |
| [`q11.sql`](queries/q11.sql) | Detalles de venta con cantidad mayor que diez y descuento |
| [`q12.sql`](queries/q12.sql) | Catálogo de productos organizado por categoría |
| [`q13.sql`](queries/q13.sql) | Ventas de clientes en ciudades terminadas en “o” o “a” |
| [`q14.sql`](queries/q14.sql) | Vendedores, regiones y supervisores |
| [`q15.sql`](queries/q15.sql) | Volumen y recaudación por forma de pago en 2018 |
| [`q16.sql`](queries/q16.sql) | Estadísticas de precios por categoría |
| [`q17.sql`](queries/q17.sql) | Facturación por ciudad y estado |
| [`q18.sql`](queries/q18.sql) | Ventas y comisiones por vendedor en Bajío y Norte |
| [`q19.sql`](queries/q19.sql) | Desempeño de ventas y comisiones por supervisor |
| [`q20.sql`](queries/q20.sql) | Productos con mayor y menor recaudación |
| [`q21.sql`](queries/q21.sql) | Facturación y comisiones mensuales de 2018 |

Las capturas de resultados se encuentran en [`../docs/assets/`](../docs/assets/) y se presentan junto con el análisis en el [informe técnico](../docs/informe.md).
