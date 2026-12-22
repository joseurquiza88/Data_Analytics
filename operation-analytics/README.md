
# E-commerce Operations Analytics

**End-to-End Data Analytics Project | Python · SQL Server · Power BI**

## 📌 Descripción del proyecto

**E-commerce Operations Analytics** es un proyecto de análisis de datos orientado a simular y analizar las operaciones de una empresa de comercio electrónico, desde la gestión comercial hasta los procesos de abastecimiento, inventario y logística.

El proyecto utiliza datasets sintéticos que representan distintas áreas del negocio y busca desarrollar un flujo de trabajo end-to-end que permita transformar datos operativos en información confiable para el análisis y la toma de decisiones.

A través de distintas herramientas, se trabaja sobre las diferentes etapas del ciclo de vida de los datos: exploración, validación de calidad, integración, transformación, modelado dimensional, visualización y automatización.

El desarrollo se encuentra **en curso** y contempla cinco etapas de trabajo.

## 🎯 Objetivos

- Evaluar la calidad y consistencia de los datos operativos.
- Integrar información de distintas áreas del negocio en una base de datos relacional.
- Diseñar un modelo dimensional que facilite el análisis de la información.
- Construir indicadores clave de desempeño (KPIs) comerciales y operativos.
- Desarrollar dashboards interactivos para el seguimiento del negocio.
- Implementar procesos automatizados de actualización y control de datos.

## 🛠️ Herramientas y tecnologías

| Herramienta | Aplicación |
|---|---|
| Python | Exploración, limpieza, transformación y automatización de datos. |
| Pandas y NumPy | Manipulación, análisis y validación de datasets. |
| SQL Server | Almacenamiento, integración, consultas y modelado de datos. |
| T-SQL | Transformación de datos y construcción del Data Warehouse. |
| Power BI | Modelado analítico, medidas DAX y dashboards interactivos. |
| DAX | Cálculo de métricas e indicadores de negocio. |

## ⚙️ Metodología y arquitectura

El proyecto se organiza en cinco etapas:

### 1. Exploración y calidad de datos | Python

Análisis individual de los datasets para comprender su estructura, identificar problemas de calidad y validar la consistencia de la información antes de integrarla.

Principales actividades:
- Análisis de estructura y tipos de datos.
- Identificación de valores nulos y duplicados.
- Análisis de valores únicos y distribuciones.
- Detección de inconsistencias y valores atípicos.
- Validación de identificadores y relaciones entre tablas.
- Revisión de la consistencia temporal de los registros.

### 2. Integración y almacenamiento | SQL Server

Centralización de los datasets en una base de datos relacional.

Principales actividades:
- Creación de la base de datos.
- Implementación del esquema `staging`.
- Importación de archivos CSV.
- Definición de claves primarias y foráneas.
- Validación de integridad referencial.
- Controles de estructura y calidad mediante SQL.

### 3. Modelado analítico | Data Warehouse

Transformación de los datos operativos en una estructura optimizada para el análisis.

Principales actividades:
- Diseño de tablas de hechos y dimensiones.
- Transformación y depuración de datos desde `staging`.
- Construcción de un modelo dimensional mediante esquema estrella (*Star Schema*).
- Definición de métricas e indicadores clave de desempeño (KPIs).

### 4. Business Intelligence | Power BI

Desarrollo de herramientas de visualización y análisis para evaluar el desempeño del negocio.

Principales actividades:
- Conexión de Power BI con el Data Warehouse.
- Desarrollo de medidas y cálculos mediante DAX.
- Diseño de dashboards interactivos.
- Análisis de ventas, inventario, abastecimiento y logística.
- Identificación de tendencias, desvíos y oportunidades de mejora.

### 5. Automatización y actualización de datos | Data Pipeline & Automation

Desarrollo de procesos automatizados para incorporar periódicamente nuevos registros y mantener actualizada la información.

Principales actividades:
- Generación de nuevos datos sintéticos para simular la actividad del negocio.
- Implementación de cargas incrementales.
- Automatización de procesos ETL/ELT.
- Definición de frecuencias de actualización diarias, semanales y mensuales.
- Programación de ejecuciones automáticas.
- Implementación de controles de calidad e integridad.
- Monitoreo de procesos y registro de errores.

## 🔄 Flujo de trabajo

La arquitectura prevista contempla el siguiente flujo:

```text
       DATASETS CSV
            │
            ▼
    PYTHON - PANDAS
 Exploración y validación
      de calidad
            │
            ▼
      SQL SERVER
        STAGING
   Datos integrados
            │
            ▼
      SQL SERVER
     DATA WAREHOUSE
      Star Schema
            │
            ▼
        POWER BI
    Modelo analítico
      Medidas DAX
       Dashboards
```

En una etapa posterior, se incorporarán procesos automatizados para generar, transformar e integrar nuevos registros, actualizando periódicamente el Data Warehouse y los indicadores de negocio.

## 📊 Áreas de análisis

El proyecto contempla el análisis de distintas dimensiones de la operación de un e-commerce:

- **Comercial:** ventas, pedidos, productos y categorías.
- **Clientes:** comportamiento y características de los clientes.
- **Pagos:** medios de pago, aprobaciones y rechazos.
- **Inventario:** niveles de stock y movimientos entre depósitos.
- **Abastecimiento:** órdenes de compra, proveedores y recepción de mercadería.
- **Logística:** envíos, tiempos de entrega y estados de los pedidos.

## 🚧 Estado del proyecto

<sub>Proyecto en desarrollo — Las etapas se irán completando progresivamente.</sub>

- [x] Exploración inicial de los datasets y análisis de calidad de datos.
- [ ] Integración y almacenamiento en SQL Server.
- [ ] Construcción del Data Warehouse.
- [ ] Desarrollo de dashboards en Power BI.
- [ ] Automatización de procesos y actualización incremental de datos.

---

**Objetivo final:** construir una solución de análisis de datos end-to-end que integre distintas fuentes de información operativa, permita monitorear el desempeño del negocio y facilite la toma de decisiones basada en datos.
