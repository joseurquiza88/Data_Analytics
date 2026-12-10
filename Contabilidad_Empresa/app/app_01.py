
# Primera prueba
# Librerías
import streamlit as st
import pandas as pd
from datetime import datetime
from pathlib import Path
import sys

# Configuración de rutas
ROOT_DIR = Path(__file__).resolve().parent.parent
sys.path.append(str(ROOT_DIR))

img_path = ROOT_DIR / "img"

# Funciones propias
from src.pipeline_movBancarios import pipeline_movBancarios
from src.conexion import engine


# Configuración de la aplicación
st.set_page_config(
    page_title="Resumen Bancario",
    page_icon="📊",
    layout="wide"
)


# Cargar estilos CSS
def cargar_css():
    ruta_css = Path(__file__).parent / "style.css"

    if ruta_css.exists():
        with open(ruta_css, encoding="utf-8") as f:
            st.markdown(
                f"<style>{f.read()}</style>",
                unsafe_allow_html=True
            )


cargar_css()


# Función para formatear fechas
def formatear_fecha(fecha):
    if pd.notna(fecha):
        return fecha.strftime("%d/%m/%Y")
    return "Sin datos"


# Encabezado
col_logo, col_titulo = st.columns([0.5, 4])

with col_logo:
    ruta_logo = img_path / "logo.png"

    if ruta_logo.exists():
        st.image(ruta_logo, width=80)

with col_titulo:
    st.title("Resumen de Movimientos Bancarios")
    st.caption("Procesamiento y análisis de información bancaria")

st.divider()


# SIDEBAR
st.sidebar.title("Procesamiento")

opcion = st.sidebar.radio(
    "Seleccionar sección",
    ["Resumen", "Movimientos Bancarios"]
)


# RESUMEN BANCARIO
if opcion == "Resumen":

    st.markdown(
        '<div class="titulos_generales_seccion">Resumen del sistema</div>',
        unsafe_allow_html=True
    )

    # Estado del sistema
    col1, col2, col3 = st.columns(3)

    with col1:
        st.markdown("""
            <div class="card">
                <div class="card-title">Estado ETL</div>
                <div class="card-value">🟢 Operativo</div>
            </div>
        """, unsafe_allow_html=True)

    with col2:
        st.markdown("""
            <div class="card">
                <div class="card-title">Motor BD</div>
                <div class="card-value">PostgreSQL</div>
            </div>
        """, unsafe_allow_html=True)

    with col3:
        st.markdown(f"""
            <div class="card">
                <div class="card-title">Última consulta</div>
                <div class="card-value">
                    {datetime.now().strftime("%d/%m/%Y")}
                </div>
            </div>
        """, unsafe_allow_html=True)

    # Información disponible
    st.markdown(
        '<div class="subseccion">Información disponible</div>',
        unsafe_allow_html=True
    )

    try:

        banco = pd.read_sql(
            """
            SELECT
                MIN(fecha) AS desde,
                MAX(fecha) AS hasta,
                COUNT(*) AS registros
            FROM movimientos_bancarios
            """,
            engine
        )

        registros = int(banco["registros"].iloc[0])

        fecha_desde = formatear_fecha(banco["desde"].iloc[0])
        fecha_hasta = formatear_fecha(banco["hasta"].iloc[0])

        col1, col2, col3 = st.columns(3)

        with col1:
            st.markdown(f"""
                <div class="card">
                    <div class="card-title">Movimientos Bancarios</div>
                    <div class="card-value">{registros}</div>
                </div>
            """, unsafe_allow_html=True)

        with col2:
            st.markdown(f"""
                <div class="card">
                    <div class="card-title">Fecha inicial</div>
                    <div class="card-value">{fecha_desde}</div>
                </div>
            """, unsafe_allow_html=True)

        with col3:
            st.markdown(f"""
                <div class="card">
                    <div class="card-title">Fecha final</div>
                    <div class="card-value">{fecha_hasta}</div>
                </div>
            """, unsafe_allow_html=True)

        st.divider()

        st.info("""
            El sistema permite procesar extractos bancarios en PDF,
            extraer los movimientos, limpiar y validar los datos,
            y almacenarlos en PostgreSQL.
        """)

    except Exception as e:
        st.warning(
            f"No fue posible consultar la información bancaria: {e}"
        )


# PROCESAMIENTO DE MOVIMIENTOS BANCARIOS
elif opcion == "Movimientos Bancarios":

    st.subheader("Procesamiento de movimientos bancarios")

    st.write("""
        Procesa archivos PDF bancarios:

        ✔ Extracción de movimientos

        ✔ Limpieza y transformación de datos

        ✔ Clasificación de movimientos

        ✔ Validaciones de calidad

        ✔ Carga de información en PostgreSQL
    """)

    if st.button("Procesar movimientos bancarios"):

        try:
            with st.spinner("Procesando movimientos bancarios..."):

                pipeline_movBancarios()

            st.success(
                "Proceso finalizado correctamente "
                f"({datetime.now().strftime('%d/%m/%Y %H:%M')})"
            )

        except Exception as e:
            st.error(f"Error durante el procesamiento: {e}")
