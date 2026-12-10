

# Empresa ISLA ECOLÓGICA | DASHBOARD DE GESTIÓN FINANCIERA

#Comentarios, muchos movimientos fueron duplicados, otros eliminados, y los valrores tambien fueorn cambiados a partir del procesamiento del pdf de cada
# uno de los resumenes bancarios para mantener la confidencialdiad de la info.
# Pero se muestra la parte practica y su funcionalidad

# LIBRERÍAS
import streamlit as st
import pandas as pd
import plotly.express as px
import plotly.graph_objects as go

from datetime import datetime, date
from pathlib import Path
import sys

# Configuracion de rutas

ROOT_DIR = Path(__file__).resolve().parent.parent
sys.path.append(str(ROOT_DIR))

img_path = ROOT_DIR / "img"

from src.pipeline_movBancarios import pipeline_movBancarios
from src.conexion import engine


# Congfiguracion general

st.set_page_config(
    page_title="Isla Ecológica | Gestión Financiera",
    page_icon="🌿",
    layout="wide",
    initial_sidebar_state="expanded"
)


# Paletas de colores verdes

VERDE_OSCURO = "#263F32"
VERDE = "#52765B"
VERDE_CLARO = "#A8B99A"
VERDE_SUAVE = "#E7EDE5"

MARRON = "#8A6548"
MARRON_CLARO = "#C5A889"
BEIGE = "#F3EFE6"

GRIS = "#6F756F"
BLANCO = "#FFFFFF"
ROJO = "#B76E5D"


# Estilo css

def cargar_css():

    css = """
    <style>

    /* Fondo general */
    .stApp {
        background-color: #F5F4EF;
    }

    /* Ocultar elementos innecesarios */
    #MainMenu {
        visibility: hidden;
    }

    footer {
        visibility: hidden;
    }

    /* Sidebar */
    [data-testid="stSidebar"] {
        background-color: #263F32;
    }

    [data-testid="stSidebar"] * {
        color: #FFFFFF;
    }

    [data-testid="stSidebar"] [data-baseweb="select"] * {
        color: #263F32;
    }

    [data-testid="stSidebar"] input {
        color: #263F32;
    }

    /* Títulos */
    h1, h2, h3 {
        color: #263F32;
    }

    /* Encabezado */
    .header-container {
        padding: 10px 0 20px 0;
    }

    .header-subtitle {
        color: #777D74;
        font-size: 14px;
        margin-top: -10px;
    }

    /* Etiquetas de sección */
    .section-title {
        color: #263F32;
        font-size: 19px;
        font-weight: 700;
        margin-top: 15px;
        margin-bottom: 12px;
    }

    .section-caption {
        color: #777D74;
        font-size: 13px;
        margin-top: -8px;
        margin-bottom: 15px;
    }

    /* Tarjetas KPI */
    .kpi-card {
        background-color: #FFFFFF;
        border-radius: 12px;
        padding: 19px 20px;
        border: 1px solid #E6E4DC;
        border-left: 5px solid #52765B;
        min-height: 115px;
        box-shadow: 0px 2px 8px rgba(38, 63, 50, 0.04);
    }

    .kpi-title {
        font-size: 13px;
        color: #777D74;
        font-weight: 500;
        margin-bottom: 10px;
    }

    .kpi-value {
        font-size: 25px;
        font-weight: 700;
        color: #263F32;
    }

    .kpi-description {
        font-size: 11px;
        color: #92968F;
        margin-top: 5px;
    }

    /* Paneles */
    .info-panel {
        background-color: #E7EDE5;
        padding: 16px 20px;
        border-radius: 10px;
        color: #263F32;
        font-size: 13px;
    }

    /* Botones */
    .stButton > button {
        background-color: #52765B;
        color: white;
        border-radius: 8px;
        border: none;
        padding: 10px 18px;
        font-weight: 600;
    }

    .stButton > button:hover {
        background-color: #263F32;
        color: white;
        border: none;
    }

    /* Separadores */
    hr {
        border-color: #E2DED4;
    }

    </style>
    """

    st.markdown(css, unsafe_allow_html=True)


cargar_css()


    # funciones auxiliares

def formato_moneda(valor):

    if pd.isna(valor):
        valor = 0

    return f"$ {valor:,.2f}".replace(",", "X").replace(".", ",").replace("X", ".")


def mostrar_kpi(titulo, valor, descripcion="", color=VERDE):

    st.markdown(
        f"""
        <div class="kpi-card" style="border-left-color:{color};">
            <div class="kpi-title">{titulo}</div>
            <div class="kpi-value">{valor}</div>
            <div class="kpi-description">{descripcion}</div>
        </div>
        """,
        unsafe_allow_html=True
    )


def titulo_seccion(titulo, descripcion=None):

    st.markdown(
        f'<div class="section-title">{titulo}</div>',
        unsafe_allow_html=True
    )

    if descripcion:
        st.markdown(
            f'<div class="section-caption">{descripcion}</div>',
            unsafe_allow_html=True
        )


# Conexion y consulta de datos

@st.cache_data(ttl=60)
def cargar_movimientos():

    query = """
        SELECT
            id,
            fecha,
            comprobante,
            movimiento,
            debito,
            credito,
            saldo_en_cuenta,
            categoria,
            archivo_origen
        FROM movimientos_bancarios
        ORDER BY fecha, id
    """

    df = pd.read_sql(query, engine)

    if df.empty:
        return df

    df["fecha"] = pd.to_datetime(
        df["fecha"],
        errors="coerce"
    )

    columnas_numericas = [
        "debito",
        "credito",
        "saldo_en_cuenta"
    ]

    for columna in columnas_numericas:
        df[columna] = pd.to_numeric(
            df[columna],
            errors="coerce"
        ).fillna(0)

    df["categoria"] = (
        df["categoria"]
        .fillna("Sin categoría")
        .astype(str)
        .str.strip()
        .replace("", "Sin categoría")
    )

    df["movimiento"] = (
        df["movimiento"]
        .fillna("Sin descripción")
    )

    df = df.dropna(subset=["fecha"])

    return df


# Encabezado

col_logo, col_header = st.columns([0.7, 5])

with col_logo:

    ruta_logo = img_path / "logo.png"

    if ruta_logo.exists():
        st.image(str(ruta_logo), width=85)
    else:
        st.markdown("🌿")

with col_header:

    st.markdown(
        """
        <div class="header-container">
            <h1 style="margin-bottom:0;">Isla Ecológica</h1>
            <div class="header-subtitle">
                Gestión financiera | Análisis de movimientos bancarios
            </div>
        </div>
        """,
        unsafe_allow_html=True
    )

st.divider()


# sidebar, zona superior

st.sidebar.markdown("## 🌿 Empresa")

st.sidebar.caption("Panel de gestión financiera")

st.sidebar.divider()

opcion = st.sidebar.radio(
    "NAVEGACIÓN",
    [
        "Dashboard",
        "Movimientos bancarios",
        "Procesamiento ETL"
    ]
)

st.sidebar.divider()

st.sidebar.caption(
    "Sistema de procesamiento y análisis de información bancaria"
)


# Cargar la info

try:

    df = cargar_movimientos()

except Exception as e:

    st.error(
        f"No fue posible conectarse con PostgreSQL: {e}"
    )

    st.stop()


# =Validacion de los datos

if df.empty:

    st.warning(
        "Todavía no hay movimientos bancarios cargados."
    )

    if opcion == "Procesamiento ETL":

        st.info(
            "Podés ejecutar el procesamiento de extractos bancarios "
            "desde esta sección."
        )

    else:

        st.info(
            "Ingresá a Procesamiento ETL para cargar los extractos bancarios."
        )

    if opcion != "Procesamiento ETL":
        st.stop()


# Filtros generales

if not df.empty:

    fecha_min = df["fecha"].min().date()
    fecha_max = df["fecha"].max().date()

    st.sidebar.markdown("### FILTROS")

    rango_fechas = st.sidebar.date_input(
        "Período de análisis",
        value=(fecha_min, fecha_max),
        min_value=fecha_min,
        max_value=fecha_max,
        format="DD/MM/YYYY"
    )

    categorias = sorted(
        df["categoria"].dropna().unique().tolist()
    )

    categorias_seleccionadas = st.sidebar.multiselect(
        "Categorías",
        options=categorias,
        default=categorias
    )

    if isinstance(rango_fechas, (tuple, list)) and len(rango_fechas) == 2:

        fecha_inicio, fecha_fin = rango_fechas

    else:

        fecha_inicio, fecha_fin = fecha_min, fecha_max

    df_filtrado = df[
        (df["fecha"].dt.date >= fecha_inicio)
        &
        (df["fecha"].dt.date <= fecha_fin)
        &
        (df["categoria"].isin(categorias_seleccionadas))
    ].copy()

else:

    df_filtrado = df.copy()


# Dashboard

if opcion == "Dashboard":

    titulo_seccion(
        "Resumen financiero",
        "Indicadores generales del período seleccionado."
    )

    if df_filtrado.empty:

        st.warning(
            "No hay movimientos para los filtros seleccionados."
        )

        st.stop()

    # Indicadores

    ingresos = df_filtrado["credito"].sum()
    egresos = df_filtrado["debito"].sum()

    flujo_neto = ingresos - egresos

    cantidad_movimientos = len(df_filtrado)

    saldo_actual = (
        df_filtrado
        .sort_values(["fecha", "id"])
        ["saldo_en_cuenta"]
        .iloc[-1]
    )

    col1, col2, col3, col4 = st.columns(4)

    with col1:

        mostrar_kpi(
            "INGRESOS",
            formato_moneda(ingresos),
            "Total de créditos",
            VERDE
        )

    with col2:

        mostrar_kpi(
            "EGRESOS",
            formato_moneda(egresos),
            "Total de débitos",
            MARRON
        )

    with col3:

        color_flujo = VERDE if flujo_neto >= 0 else ROJO

        mostrar_kpi(
            "FLUJO NETO",
            formato_moneda(flujo_neto),
            "Ingresos menos egresos",
            color_flujo
        )

    with col4:

        mostrar_kpi(
            "MOVIMIENTOS",
            f"{cantidad_movimientos:,}".replace(",", "."),
            "Registros analizados",
            MARRON_CLARO
        )

    st.markdown("")

    #  Evolucion

    titulo_seccion(
        "Evolución financiera mensual",
        "Comparación de ingresos, egresos y flujo neto por mes y año."
    )

    df_filtrado["periodo"] = (
        df_filtrado["fecha"]
        .dt.to_period("M")
        .dt.to_timestamp()
    )

    mensual = (
        df_filtrado
        .groupby("periodo", as_index=False)
        .agg(
            ingresos=("credito", "sum"),
            egresos=("debito", "sum")
        )
    )

    mensual["flujo_neto"] = (
        mensual["ingresos"] - mensual["egresos"]
    )

    col1, col2 = st.columns([1.5, 1])

    with col1:

        fig_mensual = go.Figure()

        fig_mensual.add_trace(
            go.Bar(
                x=mensual["periodo"],
                y=mensual["ingresos"],
                name="Ingresos",
                marker_color=VERDE
            )
        )

        fig_mensual.add_trace(
            go.Bar(
                x=mensual["periodo"],
                y=mensual["egresos"],
                name="Egresos",
                marker_color=MARRON_CLARO
            )
        )

        fig_mensual.update_layout(
            barmode="group",
            height=370,
            plot_bgcolor="white",
            paper_bgcolor="white",
            font=dict(color=VERDE_OSCURO),
            margin=dict(l=15, r=15, t=30, b=15),
            legend=dict(
                orientation="h",
                y=1.12
            ),
            xaxis_title="Mes",
            yaxis_title="Importe ($)",
            hovermode="x unified"
        )

        st.plotly_chart(
            fig_mensual,
            use_container_width=True
        )

    with col2:

        fig_flujo = px.bar(
            mensual,
            x="periodo",
            y="flujo_neto",
            labels={
                "periodo": "Mes",
                "flujo_neto": "Flujo neto ($)"
            }
        )

        fig_flujo.update_traces(
            marker_color=[
                VERDE if valor >= 0 else ROJO
                for valor in mensual["flujo_neto"]
            ],
            hovertemplate="%{x|%m/%Y}<br>Flujo: $%{y:,.2f}<extra></extra>"
        )

        fig_flujo.add_hline(
            y=0,
            line_dash="dash",
            line_color=GRIS
        )

        fig_flujo.update_layout(
            height=370,
            plot_bgcolor="white",
            paper_bgcolor="white",
            font=dict(color=VERDE_OSCURO),
            margin=dict(l=15, r=15, t=30, b=15),
            xaxis_title="Mes",
            yaxis_title="Flujo neto ($)"
        )

        st.plotly_chart(
            fig_flujo,
            use_container_width=True
        )

    st.divider()

    # Analaisis de egresos

    titulo_seccion(
        "Análisis de gastos",
        "Distribución de egresos según las categorías registradas."
    )

    gastos_categoria = (
        df_filtrado[df_filtrado["debito"] > 0]
        .groupby("categoria", as_index=False)
        .agg(total_gastado=("debito", "sum"))
        .sort_values("total_gastado", ascending=False)
    )

    col1, col2 = st.columns([1, 1.3])

    with col1:

        if not gastos_categoria.empty:

            fig_categoria = px.pie(
                gastos_categoria,
                names="categoria",
                values="total_gastado",
                hole=0.58,
                color_discrete_sequence=[
                    VERDE_OSCURO,
                    VERDE,
                    VERDE_CLARO,
                    MARRON,
                    MARRON_CLARO,
                    "#D7C8B5",
                    "#9A9D85"
                ]
            )

            fig_categoria.update_traces(
                textposition="inside",
                textinfo="percent",
                hovertemplate=(
                    "%{label}<br>"
                    "$%{value:,.2f}<br>"
                    "%{percent}<extra></extra>"
                )
            )

            fig_categoria.update_layout(
                height=390,
                paper_bgcolor="white",
                font=dict(color=VERDE_OSCURO),
                margin=dict(l=10, r=10, t=20, b=10),
                legend=dict(
                    orientation="h",
                    y=-0.1
                )
            )

            st.plotly_chart(
                fig_categoria,
                use_container_width=True
            )

        else:

            st.info("No hay egresos categorizados para mostrar.")

    with col2:

        if not gastos_categoria.empty:

            fig_barras = px.bar(
                gastos_categoria,
                x="total_gastado",
                y="categoria",
                orientation="h",
                text="total_gastado",
                labels={
                    "total_gastado": "Total gastado ($)",
                    "categoria": "Categoría"
                }
            )

            fig_barras.update_traces(
                marker_color=VERDE,
                texttemplate="$%{x:,.2f}",
                textposition="outside",
                cliponaxis=False
            )

            fig_barras.update_layout(
                height=390,
                plot_bgcolor="white",
                paper_bgcolor="white",
                font=dict(color=VERDE_OSCURO),
                margin=dict(l=10, r=50, t=20, b=10),
                yaxis=dict(autorange="reversed")
            )

            st.plotly_chart(
                fig_barras,
                use_container_width=True
            )

    st.divider()

    # -Evolucion del saldo

    titulo_seccion(
        "Evolución del saldo bancario",
        "Último saldo registrado para cada día del período."
    )

    saldo_diario = (
        df_filtrado[
            df_filtrado["saldo_en_cuenta"].notna()
        ]
        .sort_values(["fecha", "id"])
        .drop_duplicates(
            subset=["fecha"],
            keep="last"
        )
    )

    if not saldo_diario.empty:

        fig_saldo = px.area(
            saldo_diario,
            x="fecha",
            y="saldo_en_cuenta",
            labels={
                "fecha": "Fecha",
                "saldo_en_cuenta": "Saldo bancario ($)"
            }
        )

        fig_saldo.update_traces(
            line_color=VERDE,
            fillcolor="rgba(82, 118, 91, 0.18)"
        )

        fig_saldo.update_layout(
            height=350,
            plot_bgcolor="white",
            paper_bgcolor="white",
            font=dict(color=VERDE_OSCURO),
            margin=dict(l=15, r=15, t=20, b=15),
            hovermode="x unified"
        )

        st.plotly_chart(
            fig_saldo,
            use_container_width=True
        )

    else:

        st.info("No hay saldos disponibles para el período seleccionado.")

    st.divider()

    # Mayores egresos
    titulo_seccion(
        "Principales egresos individuales",
        "Movimientos con mayor importe de débito."
    )

    mayores_egresos = (
        df_filtrado[df_filtrado["debito"] > 0]
        .sort_values("debito", ascending=False)
        .head(10)
        [[
            "fecha",
            "movimiento",
            "categoria",
            "debito"
        ]]
        .copy()
    )

    if not mayores_egresos.empty:

        mayores_egresos["fecha"] = (
            mayores_egresos["fecha"].dt.strftime("%d/%m/%Y")
        )

        mayores_egresos = mayores_egresos.rename(
            columns={
                "fecha": "Fecha",
                "movimiento": "Descripción",
                "categoria": "Categoría",
                "debito": "Importe"
            }
        )

        st.dataframe(
            mayores_egresos,
            use_container_width=True,
            hide_index=True
        )

    else:

        st.info("No hay egresos registrados.")

    # Pie

    st.markdown(
        """
        <div class="info-panel">
            Análisis financiero basado en los movimientos bancarios
            almacenados en PostgreSQL. Los resultados dependen de la
            información disponible y de la clasificación de los movimientos.
        </div>
        """,
        unsafe_allow_html=True
    )


# Movimientos bancarios
elif opcion == "Movimientos bancarios":

    titulo_seccion(
        "Movimientos bancarios",
        "Consulta y descarga de los registros procesados."
    )

    if df_filtrado.empty:

        st.warning("No hay movimientos para los filtros seleccionados.")

    else:

        df_tabla = df_filtrado.copy()

        df_tabla["fecha"] = (
            df_tabla["fecha"].dt.strftime("%d/%m/%Y")
        )

        columnas = [
            "fecha",
            "comprobante",
            "movimiento",
            "categoria",
            "debito",
            "credito",
            "saldo_en_cuenta",
            "archivo_origen"
        ]

        df_tabla = df_tabla[columnas].rename(
            columns={
                "fecha": "Fecha",
                "comprobante": "Comprobante",
                "movimiento": "Movimiento",
                "categoria": "Categoría",
                "debito": "Débito",
                "credito": "Crédito",
                "saldo_en_cuenta": "Saldo en cuenta",
                "archivo_origen": "Archivo origen"
            }
        )

        st.dataframe(
            df_tabla,
            use_container_width=True,
            hide_index=True,
            height=500
        )

        # Descargar CSV
        csv = df_tabla.to_csv(
            index=False,
            sep=";",
            decimal=",",
            encoding="utf-8-sig"
        )

        st.download_button(
            label="⬇ Descargar movimientos en CSV",
            data=csv,
            file_name="movimientos_bancarios.csv",
            mime="text/csv"
        )


# Procesamiento ETL


elif opcion == "Procesamiento ETL":

    titulo_seccion(
        "Procesamiento de movimientos bancarios",
        "Extracción, transformación, validación y carga de extractos bancarios."
    )

    st.markdown(
        """
        <div class="info-panel">
            <b>Pipeline ETL</b><br><br>
            1. Extracción de movimientos desde archivos PDF.<br>
            2. Limpieza y transformación de datos.<br>
            3. Clasificación de movimientos bancarios.<br>
            4. Validación de calidad de los datos.<br>
            5. Carga de registros en PostgreSQL.
        </div>
        """,
        unsafe_allow_html=True
    )

    st.markdown("")

    st.warning(
        "Antes de ejecutar el proceso, verificá que los archivos PDF "
        "estén ubicados en la carpeta de entrada configurada en el pipeline."
    )

    if st.button(
        "▶ Procesar movimientos bancarios",
        use_container_width=True
    ):

        try:

            with st.spinner(
                "Procesando extractos bancarios..."
            ):

                pipeline_movBancarios()

            st.cache_data.clear()

            st.success(
                "El procesamiento finalizó correctamente."
            )

            st.caption(
                f"Última ejecución: {datetime.now().strftime('%d/%m/%Y %H:%M:%S')}"
            )

            st.rerun()

        except Exception as e:

            st.error(
                f"Se produjo un error durante el procesamiento: {e}"
            )



