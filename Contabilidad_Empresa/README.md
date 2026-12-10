![Banner del proyecto](/Contabilidad_Empresa/img/banner_finanzas.png)

# Automatización y análisis de resúmenes bancarios

Sistema de procesamiento y análisis de resúmenes bancarios desarrollado con **Python, PostgreSQL y Streamlit**. El proyecto permite extraer movimientos desde archivos PDF, transformar y validar los datos, almacenarlos en una base de datos relacional y utilizarlos para realizar consultas y análisis financieros.

---

## 1. Problema que resuelve

La información de los movimientos bancarios suele encontrarse distribuida en documentos PDF, lo que dificulta su consulta, organización y análisis.

Este proyecto busca automatizar la extracción y el procesamiento de esa información, transformando los movimientos bancarios en datos estructurados y centralizados.

De esta manera, se facilita el seguimiento de ingresos, egresos, saldos y otros indicadores relevantes para el análisis financiero de la empresa.

## 2. Resultado

Se desarrolló un flujo de procesamiento que conecta los resúmenes bancarios en PDF con una base de datos PostgreSQL y una aplicación interactiva para consultar y analizar la información.

**Resultados del proyecto:**

- Extracción automatizada de movimientos bancarios desde archivos PDF.
- Limpieza, transformación y normalización de los registros.
- Validación de los datos antes de su almacenamiento.
- Centralización de la información en PostgreSQL.
- Consultas SQL para analizar el comportamiento de los movimientos.
- Aplicación desarrollada con Streamlit para visualizar indicadores y explorar la información.

**Métricas del procesamiento**

Completar con los resultados reales obtenidos al ejecutar el pipeline:

| Indicador | Resultado |
|---|---|
| Archivos PDF procesados | 7 |
| Movimientos bancarios extraídos | 654 |
| Período de información disponible | 2026-01-02 - 2026-07-3|
| Registros almacenados en PostgreSQL | 654 |



## 3. ¿Cómo funciona?

El proyecto sigue un flujo de procesamiento ETL (Extract, Transform, Load).

```mermaid
flowchart TD
    A["Resúmenes bancarios PDF"] --> B["Extracción de movimientos"]
    B --> C["Limpieza y transformación"]
    C --> D["Validación de datos"]
    D --> E["Carga en PostgreSQL"]
    E --> F["Consultas SQL y análisis exploratorio"]
    F --> G["Dashboard interactivo con Streamlit"]
    G --> H["Indicadores y visualizaciones financieras"]
```

### Etapas del proceso

**1. Extracción**

Se procesan los archivos PDF para recuperar la información de los movimientos bancarios, incluyendo fechas, comprobantes, descripciones, débitos, créditos y saldos.

**2. Transformación**

Los datos extraídos se preparan para su análisis mediante tareas de limpieza y normalización:

- Normalización de nombres de columnas.
- Conversión de fechas y valores numéricos.
- Tratamiento de valores faltantes.
- Preparación de los registros para su almacenamiento.

**3. Validación**

Se realizan controles para evaluar la consistencia de la información, detectar posibles duplicados y verificar que los registros puedan incorporarse correctamente a la base de datos.

**4. Carga**

Los movimientos procesados se almacenan en PostgreSQL, utilizando una estructura relacional que permite realizar consultas posteriores.

**5. Análisis y visualización**

La información almacenada se consulta mediante SQL y se presenta en una aplicación desarrollada con Streamlit.

## 4. Desafíos y decisiones técnicas

Durante el desarrollo se abordaron diferentes desafíos relacionados con la extracción, organización y análisis de información bancaria.

### Procesamiento de documentos PDF

Uno de los principales desafíos fue transformar información contenida en documentos PDF en registros estructurados que pudieran utilizarse posteriormente en análisis.

Se trabajó en la extracción y normalización de los campos correspondientes a cada movimiento bancario.

### Normalización de datos

Fue necesario homogeneizar los tipos de datos y los nombres de las columnas para garantizar su compatibilidad con la estructura de PostgreSQL.

Se prestó especial atención a:

- Formatos de fechas.
- Importes correspondientes a débitos y créditos.
- Valores faltantes.
- Descripciones de movimientos.
- Identificación de los archivos de origen.

### Diseño de la base de datos

Se utilizó PostgreSQL para centralizar la información y separar el procesamiento de documentos de las consultas analíticas.

La tabla principal es `movimientos_bancarios`, que contiene los registros extraídos y procesados.

También se contempla `archivos_procesados` para registrar información sobre los documentos procesados y sus ejecuciones.

### Consultas SQL y análisis temporal

Se trabajó con consultas SQL para responder preguntas relacionadas con el comportamiento financiero de la empresa.

Una decisión importante fue utilizar la columna `fecha` para construir los períodos mensuales mediante funciones de fecha de PostgreSQL, en lugar de depender de un campo de mes almacenado como texto.

Esto permite diferenciar correctamente períodos como enero de distintos años y mantener un orden cronológico consistente.

## 5. Validaciones y controles de calidad

El procesamiento contempla controles orientados a mejorar la consistencia de los datos almacenados.

Entre las verificaciones realizadas se incluyen:

- Revisión de valores faltantes en campos relevantes.
- Conversión y validación de tipos de datos.
- Identificación de posibles movimientos duplicados.
- Comprobación de fechas y valores numéricos.
- Verificación de la cantidad de registros cargados.
- Revisión de los movimientos almacenados en PostgreSQL.

También se desarrollaron consultas para identificar registros duplicados considerando combinaciones de fecha, comprobante, descripción e importes.

Estas validaciones permiten detectar posibles inconsistencias antes de utilizar los datos en el análisis financiero.


## 6. Estructura del proyecto

La siguiente estructura representa la organización general del desarrollo. Ajustar los nombres de notebooks y módulos a los archivos definitivos del repositorio.

```text
automatizacion-analisis-resumenes-bancarios/
│
├── app/
│   ├── app.py
│   └── style.css
│
├── src/
│   ├── conexion.py
│   ├── extract.py
│   ├── load.py
│   ├── main.py
│   ├── test.py
│   ├── transform.py
│   └── pipeline_movBancarios.py
│
├── notebooks/
│   ├── analisis_movimientos_bancarios.ipynb
│   ├── estructuracion_base_datos.ipynb
│   └── movimientos_bancarios.ipynb
│
├── data/
│   └──
├── powerBI/
│   └── 
│
├── img/
│   └── img varias consultas
│
├── sql/
│   └── schema.sql
│
├── requirements.txt
├── .gitignore
└── README.md
```

**Descripción de los componentes:**

| Componente | Función |
|---|---|
| `app/` | Aplicación interactiva desarrollada con Streamlit. |
| `src/` | Módulos de conexión y procesamiento. |
| `notebooks/` | Exploración y análisis de los movimientos bancarios. |
| `data/` | Archivos de entrada de ejemplo, si corresponde. |
| `img/` | Recursos gráficos de la aplicación. |
| `schema.sql` | Definición de la estructura de la base de datos. |
| `requirements.txt` | Dependencias necesarias para ejecutar el proyecto. |


## Vista previa del dashboard

![img](img/dashboard.gif)

## 7. Limitaciones y próximos pasos

El proyecto constituye una solución de procesamiento y análisis de movimientos bancarios, pero presenta oportunidades de mejora y ampliación.

Algunas líneas de trabajo futuras son:

- Ampliar la compatibilidad con diferentes formatos de resúmenes bancarios.
- Mejorar la detección de movimientos duplicados y el control de archivos ya procesados.
- Perfeccionar las reglas de clasificación automática de movimientos.
- Incorporar controles adicionales sobre la integridad y consistencia de los datos.
- Mejorar el seguimiento histórico de ingresos, egresos y saldos.
- Incorporar nuevos indicadores y herramientas de análisis financiero.
- Fortalecer el registro de errores y la trazabilidad de las ejecuciones del pipeline.

---

## Tecnologías

**Python · Pandas · PostgreSQL · SQL · SQLAlchemy · Streamlit · Plotly · Jupyter Notebook · Git**

---

### Nota sobre los datos y la privacidad

El desarrollo y las pruebas del proceso de extracción, transformación y carga (ETL) se realizaron utilizando resúmenes bancarios reales. Sin embargo, por motivos de confidencialidad y protección de la información financiera, los datos utilizados para presentar los análisis, las métricas y las visualizaciones fueron modificados.

Por lo tanto, los resultados que se muestran en este repositorio y en la aplicación tienen fines exclusivamente demostrativos y permiten ilustrar la funcionalidad del proyecto, pero no representan la situación financiera real de la empresa.

*Proyecto desarrollado como aplicación de herramientas de análisis de datos y automatización a una necesidad de gestión administrativa y financiera.*
