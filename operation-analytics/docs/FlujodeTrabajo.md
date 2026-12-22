## Metodología y arquitectura del proyecto

El proyecto **E-commerce Operations Analytics** se desarrolla mediante un flujo de trabajo end-to-end que integra Python, SQL Server y Power BI. El objetivo es transformar datos operativos en información confiable para analizar el desempeño comercial y logístico del negocio.

### Etapa 1. Exploración y calidad de datos | Python

**Objetivo:** comprender la estructura de los datos, evaluar su calidad e identificar posibles inconsistencias antes de incorporarlos a la base de datos.

Actividades:
- Análisis de la estructura de los datasets: cantidad de registros y columnas.
- Identificación y revisión de tipos de datos.
- Detección de valores nulos y registros duplicados.
- Análisis de valores únicos y distribuciones.
- Identificación de errores, inconsistencias y valores atípicos.
- Análisis de consistencia y secuencia temporal de las fechas.

Tambien se desarrollan taras de validación entre tablas

- Comprobar que los IDs de las tablas relacionadas tengan correspondencia.
- Detectar registros sin correspondencia.
- Revisar relaciones uno a uno y uno a muchos.
- Validar coherencia entre los datos relacionados.

**Herramientas:** Python, Pandas y NumPy.

### Etapa 2. Integración y almacenamiento de datos | SQL Server

**Objetivo:** centralizar los datasets en una base de datos relacional y establecer una estructura que permita gestionar la información de manera consistente.

Actividades:
- Creación de la base de datos.
- Creación del esquema `staging` para almacenar los datos originales importados.
- Importación de los archivos CSV.
- Definición de claves primarias y foráneas.
- Validación de integridad referencial entre tablas.
- Ejecución de consultas SQL para controlar la estructura y calidad de los datos.

**Herramienta:** SQL Server.

### Etapa 3. Modelado analítico | Data Warehouse

**Objetivo:** transformar los datos operativos en una estructura optimizada para el análisis y la generación de indicadores de negocio.

Actividades:
- Diseño de dimensiones y tablas de hechos.
- Transformación y depuración de datos desde la capa `staging`.
- Construcción de un modelo dimensional mediante un esquema estrella (*Star Schema*).
- Definición de métricas e indicadores clave de desempeño (KPIs).
- Preparación de los datos para su explotación analítica.

**Herramienta:** SQL Server (T-SQL).

### Etapa 4. Business Intelligence y visualización | Power BI

**Objetivo:** desarrollar herramientas de análisis y visualización que faciliten el seguimiento del desempeño comercial y operativo y respalden la toma de decisiones.

Actividades:
- Conexión de Power BI con el Data Warehouse.
- Desarrollo de medidas y cálculos mediante DAX.
- Diseño de dashboards e indicadores interactivos.
- Análisis del desempeño de ventas, inventario, abastecimiento y logística.
- Identificación de tendencias, desvíos y oportunidades de mejora.

**Herramienta:** Power BI.

### Etapa 5. Automatización y actualización de datos | Data Pipeline & Automation

**Objetivo:** implementar un proceso automatizado de actualización de datos que permita incorporar periódicamente nueva información y mantener actualizados los indicadores y dashboards de seguimiento operativo.

La etapa contempla simular la generación de nuevos datos operativos y desarrollar un flujo automatizado de extracción, transformación y carga (ETL/ELT), con diferentes frecuencias de actualización según las necesidades del negocio.

Actividades:
- Generación de nuevos registros sintéticos para simular la actividad diaria de la empresa.
- Diseño de procesos incrementales para incorporar nuevos pedidos, pagos, movimientos de stock, compras y envíos.
- Automatización de los procesos de extracción, transformación y carga de datos (ETL/ELT).
- Definición de frecuencias de actualización según el tipo de información: diaria, semanal o mensual.
- Programación y ejecución automática de los procesos de actualización.
- Actualización de los indicadores y dashboards de seguimiento operativo en Power BI.
- Implementación de controles de calidad, integridad y consistencia sobre los nuevos registros incorporados.
- Monitoreo de ejecuciones, detección de errores y registro de resultados de cada actualización.

**Herramientas previstas:** Python, SQL Server, Power BI y herramientas de automatización y programación de tareas.

**Resultado esperado:** contar con un flujo de datos automatizado que permita mantener actualizada la información y facilitar el seguimiento periódico de los principales indicadores comerciales y operativos.

---

### Flujo de trabajo

`CSV → Python → SQL Server (Staging) → Data Warehouse → Power BI`

