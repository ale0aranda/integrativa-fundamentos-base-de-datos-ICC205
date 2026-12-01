<div align="center">

# Proyecto Integrativo ICC205

**Fundamentos de las Bases de Datos**

Transformación y modernización de la arquitectura de datos de **Distribuidora Alimentos del Pacífico S.A.**

![SQL Server](https://img.shields.io/badge/Microsoft_SQL_Server-T--SQL-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Consultas](https://img.shields.io/badge/Consultas-21-1f6feb?style=for-the-badge)
![Informe](https://img.shields.io/badge/Informe-Markdown-083fa1?style=for-the-badge&logo=markdown&logoColor=white)

[Leer el informe técnico](docs/informe.md) · [Ver el catálogo de consultas](sql/README.md)

</div>

## Descripción

El proyecto transforma un conjunto de ventas originalmente gestionado en una planilla en un modelo relacional normalizado. Incluye el script de creación y carga de datos para Microsoft SQL Server, 21 consultas analíticas independientes, los archivos Excel de referencia y un informe técnico con los modelos y resultados.

## Contenido

- **Modelo relacional:** 11 tablas con claves primarias, claves foráneas y restricciones de integridad.
- **Datos:** libros de trabajo de origen y normalizado en [`data/`](data/).
- **Consultas:** 21 archivos SQL independientes y organizados en [`sql/queries/`](sql/queries/).
- **Informe:** análisis, normalización, implementación, diagramas y capturas en [`docs/informe.md`](docs/informe.md).

### Modelo conceptual

![Modelo Entidad-Relación conceptual](docs/assets/mer_conceptual.png)

## Requisitos

- Microsoft SQL Server.
- SQL Server Management Studio (SSMS) u otra herramienta compatible con scripts T-SQL y el separador de lotes `GO`.

## Inicio rápido

1. Abre [`sql/setup.sql`](sql/setup.sql) en SSMS y ejecútalo para crear la base de datos y cargar el esquema y los datos.
2. Selecciona la base de datos `DB_Vtas_Pacifico_GrupoG05`.
3. Ejecuta las consultas individuales de [`sql/queries/`](sql/queries/) siguiendo el índice de [`sql/README.md`](sql/README.md).

> **Nota:** el script está preparado para una instalación inicial en una base vacía. No lo vuelvas a ejecutar sobre una base ya instalada.

## Estructura

```text
.
├── data/
│   ├── ventas_normalizadas.xlsx
│   └── ventas_original.xlsx
├── docs/
│   ├── assets/           # Diagramas y capturas de resultados
│   ├── informe.md        # Informe técnico renderizable en GitHub
│   └── informe.tex       # Fuente LaTeX del informe
└── sql/
    ├── queries/          # 21 consultas independientes
    ├── README.md         # Índice y guía de ejecución
    └── setup.sql         # Creación y carga de la base de datos
```

## Contexto académico

Proyecto Integrativo de **ICC205 — Fundamentos de las Bases de Datos**, Universidad Católica Silva Henríquez. Desarrollado por el **Grupo G05**. Los integrantes, el docente y el desarrollo técnico se detallan en el [informe](docs/informe.md).
