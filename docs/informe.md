# Informe técnico

## Transformación y modernización de la arquitectura de datos

| Dato | Información |
| --- | --- |
| Caso | Distribuidora Alimentos del Pacífico S.A. |
| Asignatura | ICC205 — Fundamentos de las Bases de Datos |
| Grupo | G05 |
| Institución | Universidad Católica Silva Henríquez |
| Semestre | Segundo semestre de 2026 |
| Fecha | 22 de noviembre de 2026 |
| Integrantes | Martin A. Aranda Arancibia, Natalia A. Molina Rubio, Luis F. Moraga Ortiz, Esteban A. Perez Gallardo y Tito Taylor Toshiro Bermudez Castro |
| Docente | César Enrique Correa Pimentel |

## 1. Introducción y diagnóstico

El proyecto transforma una planilla plana con 369 órdenes de venta en una base de datos relacional. El registro original mezclaba información geográfica, clientes, vendedores, supervisores, productos, formas de pago y detalles transaccionales. Esa estructura repetía datos y no garantizaba integridad referencial.

El análisis identificó dependencias entre regiones, estados y ciudades; clientes asociados a ciudades; vendedores asociados a regiones y supervisores; productos asociados a categorías; y ventas compuestas por productos. También se revisó el caso de **Bolillos**, que en el conjunto original aparecía como una combinación repetida de nombre, categoría y precio. En el modelo final se representa como un producto único, con precio `140.00` y referencia a la categoría *Productos horneados*.

Los objetivos son reducir redundancia, formalizar las relaciones entre entidades, aplicar restricciones de integridad y facilitar consultas sobre ventas, productos, comisiones, geografía, supervisión y formas de pago.

## 2. Modelo entidad-relación conceptual

El modelo identifica diez entidades: `Region`, `Estado`, `Ciudad`, `Cliente`, `Supervisor`, `Vendedor`, `Forma_Pago`, `Categoria`, `Producto` y `Venta`. La relación muchos-a-muchos entre `Venta` y `Producto` se resuelve mediante `Detalle`, cuyo atributo propio es la cantidad vendida.

![Modelo entidad-relación conceptual propuesto](assets/mer_conceptual.png)

Las relaciones principales son:

- Una región contiene varios estados; cada estado pertenece a una región.
- Un estado contiene varias ciudades; cada ciudad pertenece a un estado.
- Una ciudad puede tener varios clientes; cada cliente pertenece a una ciudad.
- Un supervisor dirige a varios vendedores; cada vendedor tiene un supervisor.
- Una región puede tener varios vendedores; cada vendedor pertenece a una región.
- Una forma de pago puede utilizarse en varias ventas; cada venta tiene una forma de pago.
- Un cliente puede realizar varias ventas; cada venta pertenece a un cliente.
- Una venta puede incluir varios productos y un producto puede aparecer en varias ventas. `Detalle` representa esta relación M:N.
- Una categoría agrupa varios productos; cada producto pertenece a una categoría.

En el modelo lógico, `Detalle` se implementa como `Detalle_Venta`, con llave primaria compuesta por `(folio, id_producto)`. La cantidad depende de la llave completa. El subtotal se obtiene de `cantidad * precio_unitario`; comisión, IVA y descuento se calculan en las consultas y no se almacenan como datos redundantes.

## 3. Modelo lógico relacional

El modelo físico está compuesto por once tablas:

![Modelo lógico relacional](assets/modelo_logico.png)

| Tabla | Llave primaria | Relaciones principales |
| --- | --- | --- |
| `Region` | `id_region` | — |
| `Estado` | `id_estado` | `id_region` → `Region` |
| `Ciudad` | `id_ciudad` | `id_estado` → `Estado` |
| `Cliente` | `id_cliente` | `id_ciudad` → `Ciudad` |
| `Supervisor` | `id_supervisor` | — |
| `Vendedor` | `id_vendedor` | `id_region` → `Region`; `id_supervisor` → `Supervisor` |
| `Forma_Pago` | `id_forma_pago` | — |
| `Categoria` | `id_categoria` | — |
| `Producto` | `id_producto` | `id_categoria` → `Categoria` |
| `Venta` | `folio` | Cliente, vendedor y forma de pago |
| `Detalle_Venta` | `(folio, id_producto)` | Venta y producto |

## 4. Normalización

### Primera forma normal (1FN)

Cada atributo almacena un valor atómico. Los productos de una venta se separan en filas de `Detalle_Venta` en vez de almacenarse como listas o grupos repetidos.

### Segunda forma normal (2FN)

En `Detalle_Venta`, `cantidad` depende de la llave completa `(folio, id_producto)`. Los datos propios de la venta y del producto permanecen en sus respectivas tablas.

### Tercera forma normal (3FN)

- La jerarquía geográfica se separa en `Ciudad`, `Estado` y `Region`.
- La categoría de un producto se mantiene en `Categoria`.
- Los supervisores se registran de forma independiente de los vendedores.
- Las formas de pago se mantienen en una tabla propia.

Así, los atributos no llave dependen de la llave de su tabla y se reducen dependencias transitivas entre entidades.

## 5. Implementación física

La implementación utiliza **Microsoft SQL Server** y T-SQL. El archivo [`../sql/setup.sql`](../sql/setup.sql) crea la base `DB_Vtas_Pacifico_GrupoG05`, define las once tablas y carga los datos. El esquema utiliza identificadores `IDENTITY`, claves primarias y foráneas, restricciones `UNIQUE` y restricciones `CHECK` para proteger valores como porcentajes de comisión y cantidades.

El conjunto descrito en el proyecto contiene 369 registros de `Venta`, 369 registros de `Detalle_Venta`, 24 productos, 14 categorías, 15 clientes y 3 supervisores, además de las entidades geográficas y comerciales.

La instalación debe ejecutarse una sola vez en una base vacía. Las consultas se encuentran separadas en [`../sql/queries/`](../sql/queries/) y su índice está en [`../sql/README.md`](../sql/README.md).

## 6. Consultas analíticas

El banco incluye 21 consultas sobre catálogo, ventas, clientes, pagos, desempeño comercial y facturación. Cada archivo SQL es la versión ejecutable de referencia; las capturas muestran los resultados incluidos con el proyecto.

### Consulta 01 — Catálogo de productos

Ordena el catálogo por nombre y permite revisar los precios unitarios.

[Abrir SQL](../sql/queries/q01.sql)

![Resultado de la consulta 01](assets/q01.png)

### Consulta 02 — Productos sobre $250

Filtra productos cuyo precio supera 250 y los ordena de mayor a menor precio.

[Abrir SQL](../sql/queries/q02.sql)

![Resultado de la consulta 02](assets/q02.png)

### Consulta 03 — Ventas del primer semestre de 2018

Muestra las ventas del vendedor 1 entre enero y junio de 2018, junto con cliente y vendedor.

[Abrir SQL](../sql/queries/q03.sql)

![Resultado de la consulta 03](assets/q03.png)

### Consulta 04 — Ciudades de los estados 1 y 4

Lista las ciudades asociadas a los estados seleccionados.

[Abrir SQL](../sql/queries/q04.sql)

![Resultado de la consulta 04](assets/q04.png)

### Consulta 05 — Pagos con cheque o efectivo

Recupera las ventas realizadas con esas formas de pago.

[Abrir SQL](../sql/queries/q05.sql)

![Resultado de la consulta 05](assets/q05.png)

### Consulta 06 — Ventas del segundo trimestre

Muestra folios y fechas de ventas entre abril y junio de 2018.

[Abrir SQL](../sql/queries/q06.sql)

![Resultado de la consulta 06](assets/q06.png)

### Consulta 07 — Productos entre $100 y $300

Filtra el catálogo por rango de precio.

[Abrir SQL](../sql/queries/q07.sql)

![Resultado de la consulta 07](assets/q07.png)

### Consulta 08 — Clientes con nombre comercial específico

Localiza clientes cuyo nombre comienza con `E` y contiene la palabra `Empresa`.

[Abrir SQL](../sql/queries/q08.sql)

![Resultado de la consulta 08](assets/q08.png)

### Consulta 09 — Ventas de septiembre de 2018

Usa funciones de fecha para localizar las operaciones de septiembre.

[Abrir SQL](../sql/queries/q09.sql)

![Resultado de la consulta 09](assets/q09.png)

### Consulta 10 — Transformación de nombres y precios

Aplica funciones de texto y calcula un precio con IVA del 19%.

[Abrir SQL](../sql/queries/q10.sql)

![Resultado de la consulta 10](assets/q10.png)

### Consulta 11 — Detalles con cantidades mayores a diez

Calcula subtotal, descuento especial del 5% y total con descuento.

[Abrir SQL](../sql/queries/q11.sql)

![Resultado de la consulta 11](assets/q11.png)

### Consulta 12 — Productos por categoría

Relaciona productos y categorías para presentar el catálogo organizado.

[Abrir SQL](../sql/queries/q12.sql)

![Resultado de la consulta 12](assets/q12.png)

### Consulta 13 — Clientes de ciudades terminadas en “o” o “a”

Relaciona ventas, clientes y ciudades para filtrar por terminación del nombre de la ciudad.

[Abrir SQL](../sql/queries/q13.sql)

![Resultado de la consulta 13](assets/q13.png)

### Consulta 14 — Vendedores, regiones y supervisores

Presenta la estructura comercial mediante vendedores, regiones y supervisores.

[Abrir SQL](../sql/queries/q14.sql)

![Resultado de la consulta 14](assets/q14.png)

### Consulta 15 — Recaudación por forma de pago

Calcula el número de transacciones y el monto recaudado por forma de pago durante 2018.

[Abrir SQL](../sql/queries/q15.sql)

![Resultado de la consulta 15](assets/q15.png)

### Consulta 16 — Estadísticas de precios por categoría

Calcula precio promedio, mínimo y máximo de los productos de cada categoría.

[Abrir SQL](../sql/queries/q16.sql)

![Resultado de la consulta 16](assets/q16.png)

### Consulta 17 — Facturación por ciudad y estado

Cuenta compras y suma ventas por ciudad y estado.

[Abrir SQL](../sql/queries/q17.sql)

![Resultado de la consulta 17](assets/q17.png)

### Consulta 18 — Comisiones por vendedor y región

Calcula ventas y comisiones de 2018 para vendedores de las regiones Bajío y Norte.

[Abrir SQL](../sql/queries/q18.sql)

![Resultado de la consulta 18](assets/q18.png)

### Consulta 19 — Desempeño por supervisor

Consolida operaciones, ventas y comisiones por supervisor.

[Abrir SQL](../sql/queries/q19.sql)

![Resultado de la consulta 19](assets/q19.png)

### Consulta 20 — Producto con mayor y menor recaudación

Identifica en una salida el producto estrella y el de menor recaudación.

[Abrir SQL](../sql/queries/q20.sql)

![Resultado de la consulta 20](assets/q20.png)

### Consulta 21 — Facturación y comisiones mensuales

Resume ventas y comisiones por mes durante 2018.

[Abrir SQL](../sql/queries/q21.sql)

![Resultado de la consulta 21](assets/q21.png)

## 7. Responsabilidad, transparencia y bien común

La calidad de los datos también tiene implicancias organizacionales. Las comisiones deben calcularse con una regla uniforme y basarse en registros trazables de ventas, vendedores y productos. Las claves y restricciones reducen inconsistencias; la separación de entidades facilita auditar quién vendió, en qué región y bajo qué supervisión.

Para un uso operativo, los resultados deben validarse antes de utilizarlos en pagos o reportes, y los cambios y permisos de acceso deben gestionarse de forma responsable.

## 8. Conclusiones

1. La migración desde una planilla plana hacia once tablas separa las entidades y formaliza sus relaciones.
2. La normalización hasta 3FN reduce redundancia y dependencias transitivas.
3. Las claves y restricciones declarativas ayudan a mantener la integridad de los datos.
4. Las 21 consultas responden preguntas de catálogo, ventas, geografía, cobros y desempeño comercial.
5. El conjunto de datos y el informe permiten revisar el proceso y los resultados de forma estructurada.

La propuesta reemplaza una estructura frágil por un modelo relacional trazable, en el que SQL Server aplica controles de integridad y las consultas permiten analizar la información sin duplicar datos derivados.
