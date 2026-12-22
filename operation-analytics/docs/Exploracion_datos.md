# Auditoría exploratoria y preparación de datos

## 1. Objetivo

Esta etapa tiene como objetivo explorar y evaluar la calidad de los datos del proyecto de e-commerce antes de incorporarlos a SQL Server y desarrollar el modelo analítico en Power BI.

Se realizó una auditoría individual de las tablas para conocer su estructura, identificar posibles problemas de calidad, analizar la consistencia de los datos y determinar qué transformaciones son necesarias antes de avanzar con el proceso de integración.

El análisis se desarrolló en Python mediante un único notebook de Jupyter, trabajando sobre los archivos CSV originales.

## 2. Metodología de trabajo

Para cada tabla se realizaron controles exploratorios y de calidad de datos, considerando los siguientes aspectos:

- **Estructura:** cantidad de registros y columnas, tipos de datos y contenido de cada variable.
- **Calidad:** identificación de valores nulos, filas duplicadas y valores repetidos en las columnas.
- **Identificadores:** revisión de claves primarias y posibles claves foráneas, considerando las relaciones entre tablas.
- **Consistencia:** análisis de formatos, rangos, fechas, valores negativos o iguales a cero y correspondencia entre variables relacionadas.
- **Distribución:** cálculo de estadísticos descriptivos, frecuencias y agrupaciones para identificar patrones y posibles valores extremos.
- **Transformaciones:** normalización de textos, conversión de tipos de datos, imputación de valores y exclusión de registros cuando se identificaron inconsistencias justificadas.

Además de la exploración individual, se realizaron comparaciones entre tablas relacionadas para verificar la consistencia de los identificadores, las cantidades y los importes.

## 3. Hallazgos por tabla

### 3.1. Tablas maestras y de referencia

Estas tablas contienen información descriptiva que permite identificar y clasificar las entidades principales del sistema.

#### Categorías

La tabla contiene 8 registros y 3 columnas, sin filas duplicadas. Se identificaron ocho categorías de productos, cada una representada por un código único de una letra mayúscula, correspondiente a la inicial de su nombre.

Se decidió normalizar los nombres de las categorías convirtiéndolos a minúsculas, eliminando tildes y espacios innecesarios. Los códigos se conservarán en mayúsculas. `categoria_id` está almacenado como numérico y se evaluará su conversión a texto en una etapa posterior.

#### Clientes

La tabla contiene 10.080 registros y 8 columnas, sin filas completamente duplicadas. `cliente_id` es único, pero se identificaron 80 grupos de nombres repetidos, correspondientes a 160 registros. Los registros de cada grupo coinciden en todos sus campos, excepto en el identificador. También presentan correos electrónicos repetidos.

Estos casos podrían corresponder a registros duplicados de un mismo cliente. Sin embargo, no se eliminarán ni combinarán por ahora, ya que sus identificadores podrían estar referenciados en otras tablas. Se conservarán para una validación posterior.

`telefono` presenta valores nulos y repetidos. Se conservarán los nulos porque el dato no resulta indispensable para los análisis previstos.

Se normalizaron los campos `ciudad` y `provincia`. En ciudad, la cantidad de valores distintos pasó de 26 a 14; provincia mantuvo sus 9 categorías. Se revisaron las combinaciones entre ambas variables y no se identificaron inconsistencias evidentes.

`fecha_registro` se convirtió a tipo datetime. El período abarca desde el 01/01/2022 hasta el 15/12/2026. La cantidad de registros por año es relativamente uniforme, aunque se observan mayores valores en 2022 y 2025. Diciembre de 2026 es un período parcial.

La variable `segmento` contiene cuatro categorías: Frecuente, Nuevo, Regular y VIP. La distribución está desbalanceada, con predominio de Regular. No se dispone de información suficiente para confirmar los criterios de clasificación, por lo que no se asignará una interpretación definitiva a estos segmentos.

#### Depósitos

La tabla contiene dos registros, correspondientes a los dos depósitos del sistema.

Se normalizaron los campos `ciudad` y `provincia`, convirtiendo los textos a minúsculas y eliminando tildes para mantener la consistencia con el resto de las tablas.

#### Productos

La tabla contiene 120 productos y 9 columnas. `producto_id` y `producto_nombre` son únicos. Se normalizaron los nombres de los productos para unificar su escritura.

Se identificaron ocho categorías, con 15 productos cada una, en concordancia con la tabla `categorias`. `categoria_id` está almacenado como entero y se evaluará su estandarización como texto.

`proveedor_id` presenta 20 valores únicos, correspondientes a los proveedores registrados. La cantidad de productos asociados varía entre proveedores, con un máximo de 9 y un mínimo de 3.

En cuanto a los importes, `precio_lista_ars` presenta una media de $80.816, mientras que `costo_unitario_ars` tiene una media de $47.944. En los 120 productos, el precio de lista supera al costo unitario. La diferencia promedio es de $32.872,50.

Al agrupar por categoría, Cocina y electrodomésticos presenta los mayores precios y costos promedio, mientras que Hogar y decoración presenta los menores. Los márgenes brutos de referencia son relativamente similares, con valores entre 37,44% y 42,41%.

Se identificaron 6 valores nulos en `peso_kg`, que se completaron mediante estimaciones basadas en información conocida. Estos valores deberán identificarse como imputados. Los pesos registrados se encuentran entre 0,31 y 11,99 kg.

`fecha_alta` se convirtió a datetime y abarca desde el 10/01/2022 hasta el 10/12/2026. Finalmente, se identificaron 5 productos inactivos. Se conservarán, ya que pueden tener operaciones históricas aunque actualmente no estén activos.

#### Proveedores

La tabla contiene 20 registros y 5 columnas, sin filas duplicadas. `proveedor_id` y `proveedor_nombre` son únicos.

Se normalizó el campo `ciudad`, convirtiendo los textos a minúsculas y eliminando tildes y espacios innecesarios.

`plazo_entrega_promedio_dias` presenta valores entre 2 y 14 días, con un promedio general de aproximadamente 8 días. Al agrupar por ciudad se observaron diferencias en los plazos promedio: Buenos Aires presenta el mayor valor, mientras que Mar del Plata y Paraná registran los menores. Estas diferencias son descriptivas y no permiten atribuir los plazos exclusivamente a la ubicación geográfica.

Todos los proveedores figuran como activos. Se conservará esta variable aunque actualmente no presente variabilidad.

#### Transportistas

La tabla contiene 5 registros y 2 columnas, sin filas duplicadas ni valores nulos. Tanto `transportista_id` como `transportista_nombre` presentan cinco valores únicos.

Se identificaron cinco transportistas: Andreani, Correo Argentino, OCA, Transporte Regional y Logística Express.

La tabla funciona como catálogo de referencia. Se deberá verificar que sus identificadores coincidan con los utilizados en `envios`.

### 3.2. Tablas de operaciones y transacciones

#### Pedidos

La tabla contiene 24.000 registros y 9 columnas. `pedido_id` es único y `deposito_id` presenta dos valores distintos, en concordancia con la tabla `depositos`.

`cliente_id` presenta 9.071 valores únicos. Como un cliente puede realizar varios pedidos, se esperan identificadores repetidos. La correspondencia con `clientes` deberá validarse mediante integridad referencial.

`fecha_hora_confirmacion` se convirtió a datetime. Las fechas se encuentran dentro del período general del dataset. En cuanto a las horas, no se registran pedidos entre las 00 y las 08 ni entre las 22 y las 23; durante el resto del día la distribución es relativamente uniforme.

`estado_pedido` presenta cinco categorías: Entregado, En tránsito, Pago rechazado, En preparación y Cancelado. El 87,05% de los pedidos figura como entregado. Se deberá contrastar la consistencia de estos estados con las tablas `pagos`, `envios` y `eventos_pedido`.

Se verificó la fórmula del importe total:

`total_ars = subtotal_ars + costo_envio_ars - descuento_ars`

Inicialmente se detectaron 17 diferencias, pero correspondían a problemas de precisión de punto flotante, con diferencias del orden de 10⁻¹². Al redondear a dos decimales, los 24.000 registros coinciden.

`subtotal_ars` presenta una media de $106.390 y una mediana de $56.755,62. Se identificaron importes elevados, con un máximo de $1.470.725, que deberán analizarse considerando los productos asociados.

En `descuento_ars` se identificaron cuatro valores de descuento: 0%, 3%, 5% y 10%. Aproximadamente el 25% de los pedidos no tiene descuento y el 75% restante presenta algún descuento. No se encontraron diferencias descriptivas importantes entre los subtotales de pedidos con y sin descuento.

También se identificaron pedidos con costo de envío igual a cero. Estos casos aparecen en distintos estados, por lo que no corresponden exclusivamente a pedidos cancelados o con pagos rechazados. Podrían responder a promociones u otras condiciones comerciales, pero no se puede confirmar su causa con los datos disponibles.

#### Detalle de pedidos

La tabla contiene inicialmente 42.751 registros, sin valores nulos ni filas completamente duplicadas. `detalle_id` es único, mientras que `pedido_id` se repite porque cada pedido puede contener varios productos.

`producto_id` presenta 120 valores únicos, en concordancia con la tabla `productos`. Se deberá validar su integridad referencial.

Se identificaron 21 registros con cantidad igual a -1 y otros 21 con cantidad igual a cero. Los importes registrados en ambos grupos son positivos, lo que genera inconsistencias al verificar la fórmula:

`total_linea_ars = cantidad × precio_unitario_ars × (1 - descuento_pct)`

Se decidió excluir los 21 registros con cantidad cero, porque no representan líneas de venta válidas. Los registros con cantidad -1 se conservarán temporalmente hasta contrastarlos con la tabla `devoluciones`, ya que podrían representar reversiones o devoluciones.

Luego de excluir las cantidades cero, quedaron 42.730 registros.

`precio_unitario_ars` presenta una media de $52.101,51 y una mediana de $31.000, con valores entre $720 y $447.500. La diferencia entre media y mediana indica una distribución asimétrica hacia la derecha.

`descuento_pct` está expresado como proporción decimal. El 75,09% de las líneas presenta descuentos distintos de cero y el 24,91% no tiene descuentos. Se conservará el formato decimal.

`total_linea_ars` presenta una media de $60.212,15, una mediana de $33.150 y valores entre $612 y $1.241.250. Se complementó el análisis con estadísticos descriptivos y un boxplot.

#### Pagos

La tabla contiene 24.000 registros y 7 columnas. `pago_id` y `pedido_id` son únicos y no presentan valores nulos. Se deberá validar la correspondencia de los pedidos con la tabla `pedidos`.

`fecha_hora_pago` estaba almacenada como texto y se convirtió a datetime. Los valores nulos se encuentran asociados exclusivamente a pagos rechazados y no realizados. Los pagos aprobados tienen todas las fechas registradas.

`monto_ars` no presenta valores nulos, ceros ni negativos. Su distribución es asimétrica hacia la derecha: la media supera a la mediana y el 50% central de los pagos se encuentra entre aproximadamente $22.667 y $139.233. Los importes más elevados merecen una revisión contextual.

`metodo_pago` presenta cuatro categorías, todas electrónicas. Sus frecuencias y distribuciones de estados son relativamente similares.

`estado_pago` contiene tres categorías: Aprobado, Rechazado y No realizado. Los pagos aprobados representan aproximadamente el 94% de los registros. El significado exacto de los pagos no realizados deberá confirmarse con las reglas de negocio.

`referencia_pago` presenta 24.000 valores únicos, sin nulos ni duplicados, incluso en los pagos no realizados. Se deberá confirmar cómo se genera este identificador.

Como cada pedido tiene un único registro en esta tabla, no es posible reconstruir reintentos de pago, rechazos previos ni cambios de método. Para analizar ese comportamiento sería necesario contar con un historial de transacciones.

La serie temporal de pagos aprobados muestra mayor actividad entre marzo y mayo y valores más bajos en diciembre. Esta última observación debe interpretarse considerando que los datos llegan solamente hasta el 17/12/2026. El análisis realizado corresponde a la cantidad de pagos aprobados, no a los importes recaudados.

#### Órdenes de compra

La tabla contiene 1.200 registros y 8 columnas, sin valores nulos ni duplicados en `compra_id`.

`proveedor_id` presenta 20 valores únicos y `deposito_id` presenta 2, en concordancia con las tablas maestras. Se deberá validar su integridad referencial.

`fecha_orden_compra` abarca desde el 03/01/2022 hasta el 12/12/2026. `fecha_recepcion` llega hasta el 29/12/2026.

El plazo de entrega presenta una media de 8,3 días, una mediana de 8 días y un rango de 1 a 19 días. Estos valores coinciden con la diferencia entre las fechas de orden y recepción, por lo que `dias_entrega` resulta consistente con las fechas registradas.

Todas las órdenes figuraban inicialmente como Recibidas. Sin embargo, se identificaron 5 órdenes con fechas de recepción posteriores al 17/12/2026. Se decidió actualizar su estado a Pendiente de recepción para evitar considerarlas recibidas antes de la fecha prevista.

El importe promedio de las órdenes es de aproximadamente $6,61 millones y el 50% central se encuentra entre $2,66 y $9,07 millones.

Queda pendiente verificar que `total_compra_ars` coincida con la suma de `total_linea_ars` de la tabla `detalle_compras`, agrupada por `compra_id`.

#### Detalle de compras

La tabla no presenta duplicados en `detalle_compra_id`. `compra_id` se repite porque una orden de compra puede incluir varios productos. Se identificaron 1.200 compras, en concordancia con la tabla `ordenes_compra`.

`producto_id` presenta 120 valores únicos, coincidentes con la tabla `productos`. Está almacenado como texto y se revisará su estandarización en una etapa posterior.

`cantidad` no presenta nulos ni valores negativos. Los valores se encuentran entre 10 y 100 unidades, con un promedio de 55.

`costo_unitario_ars` tampoco presenta valores negativos. Los importes van de $5.300 a $250.900, con un percentil 75 de $62.500. Se revisó su distribución para identificar posibles valores extremos.

Se verificó la fórmula:

`total_linea_ars = cantidad × costo_unitario_ars`

No se encontraron diferencias entre los importes registrados y los calculados.

Es importante considerar que `total_linea_ars` representa el importe de cada línea de compra, no el total de toda la orden. Para obtener el importe total por compra se deben sumar sus líneas.

### 3.3. Tablas de inventario y logística

#### Stock inicial

La tabla contiene 240 registros y 3 columnas. Representa el stock inicial de cada uno de los 120 productos en los dos depósitos.

`producto_id` se encuentra almacenado como texto. Cada producto aparece dos veces, una por depósito. `stock_inicial` es una variable numérica entera y no presenta valores iguales a cero.

Ambos depósitos cuentan con los 120 productos, aunque en distintas cantidades. El depósito 1 presenta un stock acumulado 406 unidades superior al depósito 2.

Los productos con mayor stock inicial son H0010 y D0003, con 183 y 182 unidades, respectivamente. Entre los de menor stock se encuentran D0010 y L0003, con 33 y 28 unidades, respectivamente, considerando ambos depósitos.

Esta tabla representa una fotografía inicial del inventario. Para analizar la evolución temporal del stock es necesario integrarla con `movimientos_stock`.

#### Movimientos de stock

La tabla contiene 42.122 registros y la misma cantidad de identificadores únicos en `movimiento_id`.

`producto_id` presenta 120 valores únicos y `deposito_id` hace referencia a los dos depósitos registrados. Las fechas abarcan desde el 01/01/2022 hasta el 16/12/2026.

Se identificaron tres tipos de movimientos:

- 40.082 salidas por venta.
- 1.800 entradas por reposición.
- 240 registros de stock inicial.

Predominan ampliamente las salidas por venta. Sin embargo, la cantidad de movimientos no representa necesariamente el volumen de unidades, ya que cada registro puede involucrar distintas cantidades.

`cantidad` presenta valores entre -3 y 99. El 75% de los registros tiene cantidades de -1 o inferiores. Los valores negativos y positivos podrían representar salidas y entradas de inventario, respectivamente. Se deberá verificar esta correspondencia agrupando por tipo de movimiento y signo de la cantidad.

#### Envíos

La tabla contiene 24.000 registros. `envio_id` y `pedido_id` comienzan en cero. `transportista_id` presenta valores repetidos, lo cual es esperable porque existen cinco transportistas. Su correspondencia se deberá validar con la tabla `transportistas`.

`codigo_seguimiento` no presenta duplicados y está almacenado como texto. Se deberá revisar cómo se genera este identificador.

Se analizaron cuatro campos de fechas: despacho, inicio de tránsito, entrega estimada y entrega real. Los valores nulos representan el 8,44% en las primeras tres fechas y el 12,95% en la fecha de entrega real.

Los nulos se encuentran asociados al estado del envío:

- Pendiente de despacho: 2.025 registros sin fechas registradas.
- En tránsito: 1.083 registros con despacho, inicio de tránsito y entrega estimada, pero sin fecha de entrega real.
- Entregado: 20.892 registros con todas las fechas completas.

Se verificó que los 20.892 envíos entregados respetan la secuencia cronológica esperada entre despacho, inicio de tránsito y entrega real.

Al comparar las fechas estimadas y reales, aproximadamente el 70% de los envíos se entregó antes de lo previsto y el 30% restante presentó demoras.

Se exploraron los costos logísticos mediante estadísticos descriptivos y controles de nulos, negativos, ceros y posibles valores extremos. En términos generales, los importes presentan valores razonables y se conservará la variable sin modificaciones.

Queda pendiente contrastar el período de las fechas con las demás tablas y revisar los registros de 2027 para determinar si corresponden a fechas planificadas o a inconsistencias.

#### Eventos de pedido

La tabla no presenta filas duplicadas ni valores nulos. `evento_id` es único, mientras que `pedido_id` se repite porque cada pedido puede registrar varios eventos durante su proceso.

Se observó una disminución progresiva de registros a medida que avanza el proceso:

| Evento | Registros |
|---|---:|
| Pedido confirmado | 24.000 |
| Pago aprobado | 22.704 |
| Pedido preparado | 22.704 |
| Pedido despachado | 21.975 |
| Pedido en tránsito | 21.975 |
| Pedido entregado | 20.892 |

Esta disminución es consistente con el hecho de que no todos los pedidos completan el proceso. También se verificó que no existen pedidos entregados sin un evento de despacho.

Se identificaron 26 registros con fechas posteriores al 17/12/2026, correspondientes a la última etapa del proceso. Representan el 0,1% de los registros. Se conservarán por el momento, ya que podrían corresponder a entregas planificadas.

## 4. Transformaciones y decisiones de limpieza

A partir de los controles realizados, se definieron las siguientes acciones:

### Transformaciones realizadas

- Normalización de nombres de categorías, productos, ciudades y provincias, según correspondiera, para unificar formatos.
- Conversión de campos de fecha almacenados como texto a tipo datetime.
- Conversión de variables de fecha y hora para facilitar su análisis temporal.
- Imputación de los 6 valores nulos de `peso_kg` en productos mediante estimaciones basadas en información conocida. Estos valores deberán identificarse como imputados.
- Exclusión de los 21 registros de `detalle_pedidos` con cantidad igual a cero.

### Decisiones de conservación

- Se conservarán los posibles registros duplicados de clientes hasta validar sus relaciones con otras tablas.
- Se conservarán temporalmente los 21 registros de `detalle_pedidos` con cantidad -1, pendientes de contrastar con devoluciones.
- Se conservarán los productos inactivos y la variable `activo` de proveedores, aunque actualmente todos figuren como activos.
- Se conservarán los valores nulos de teléfono en clientes.
- Se conservarán los registros con fechas futuras de eventos y envíos hasta confirmar si corresponden a fechas planificadas.
- Se conservarán las variables de identificación aunque algunas no presenten variabilidad en los registros actuales, ya que pueden resultar útiles ante futuras modificaciones del dataset.

### Ajustes definidos

- En `ordenes_compra`, se actualizará el estado de las 5 órdenes cuya fecha de recepción es posterior al 17/12/2026, pasando de Recibida a Pendiente de recepción.
- Las diferencias de precisión decimal en `pedidos.total_ars` no requieren modificaciones adicionales: los importes coinciden al redondear a dos decimales.
- Los identificadores almacenados como texto o numéricos se revisarán en una etapa posterior para definir un criterio de estandarización. No se modificarán indiscriminadamente durante esta auditoría.

## 5. Validaciones pendientes

La exploración permitió identificar cuestiones que requieren controles adicionales antes de considerar finalizada la preparación de los datos.

| Validación | Tablas involucradas | Objetivo |
|---|---|---|
| Posibles clientes duplicados | `clientes`, `pedidos` | Determinar si los registros con distintos IDs corresponden a una misma persona y evaluar sus referencias. |
| Integridad de identificadores | Tablas de operaciones y tablas maestras | Verificar las relaciones entre claves primarias y foráneas. |
| Cantidades negativas | `detalle_pedidos`, `devoluciones` | Determinar si las cantidades -1 representan devoluciones o inconsistencias. |
| Totales de órdenes de compra | `ordenes_compra`, `detalle_compras` | Comparar el total de cada orden con la suma de sus líneas. |
| Estados de pedidos y pagos | `pedidos`, `pagos`, `eventos_pedido`, `envios` | Comprobar la coherencia entre los estados de las distintas etapas. |
| Movimientos de inventario | `stock_inicial`, `movimientos_stock` | Validar los signos y tipos de movimientos y reconstruir la evolución del stock. |
| Fechas futuras | `envios`, `eventos_pedido`, `ordenes_compra` | Determinar si corresponden a eventos planificados o a inconsistencias. |
| Costos y precios extremos | `productos`, `detalle_pedidos`, `detalle_compras` | Revisar valores elevados considerando productos, categorías y operaciones. |
| Descuentos | `pedidos`, `detalle_pedidos` | Confirmar las reglas comerciales que generan los descuentos. |
| Costos de envío cero | `pedidos`, `envios` | Investigar posibles promociones, retiros en depósito u otras condiciones. |
| Segmentación de clientes | `clientes` | Conocer las reglas utilizadas para asignar los segmentos. |
| Referencias de pago | `pagos` | Confirmar cómo se generan los identificadores de referencia. |

## 6. Resultado de la auditoría

La auditoría permitió conocer la estructura y las características principales de las 15 tablas del dataset, identificar posibles problemas de calidad y realizar las primeras transformaciones justificadas.

Se detectaron casos que requieren atención, principalmente posibles duplicaciones de clientes, cantidades inconsistentes en el detalle de pedidos, fechas futuras, relaciones entre tablas y diferencias que deben verificarse entre importes generales y sus respectivos detalles.

No todos estos casos se consideran errores confirmados. Cuando no existe información suficiente para determinar su causa, se decidió conservar los registros y dejar documentada la validación pendiente.

La siguiente etapa consiste en finalizar los controles de integridad y consistencia entre tablas, consolidar las reglas de limpieza y preparar los archivos resultantes para su incorporación a la capa de staging en SQL Server.