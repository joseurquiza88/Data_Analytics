# Guía de diseño · Informe final de Tornillo Dorado

Sistema visual de la cadena ficticia Tornillo Dorado (marca ferretera: **dorado y grafito**). Se aplica con el tema `tema_tornillo_dorado.json`, los fondos `fondo_pagina.png` y `fondo_portada.png` y la grilla de abajo. Objetivo visual: `maqueta_01_portada.png`, `maqueta_02_resumen.png`, `maqueta_03_falto.png` y `maqueta_04_sobro.png` (también `maqueta_informe_final.html`). Las zonas con sus coordenadas están en `grilla_de_pagina.png`.


## 1. Idea de diseño en cinco reglas
1. **El título de cada página es la conclusión**, con una cifra. No describe: concluye.
2. **Un solo mensaje por página.** Lo importante, grande y con color; el resto, en gris.
3. **El color es una señal, no un adorno:** rojo = lo que faltó, dorado = lo que sobró o lo destacado de marca, gris = contexto. Nunca sólo color: siempre también el valor o el nombre escrito.
4. **La misma grilla en todas las páginas:** márgenes, franja superior, título y navegación en el mismo lugar.
5. **Se entiende sin quien lo presenta:** definición y límites al pie, recomendación al final.

## 2. Paleta con contraste verificado (WCAG 2.1)
Texto: al menos 4,5 a 1 (criterio 1.4.3, citado por la documentación de accesibilidad de Power BI). Gráficos y formas que transmiten información: al menos 3 a 1 (criterio 1.4.11 de WCAG 2.1; es una pauta del estándar, no de la documentación de Power BI).

| Rol | Color | Hex | Uso | Contraste (fondo) |
|---|---|---|---|---|
| Grafito 900 | ■ | `#1F2328` | Texto principal, franja superior, portada | 14,3 a 1 (sobre el fondo de página) |
| Grafito 700 | ■ | `#363C43` | Texto de etiquetas, segunda serie, botones | sobre la tarjeta blanca, más de 11 a 1 |
| Grafito 500 | ■ | `#5A6169` | Texto secundario, ejes, notas | 6,3 a 1 (tarjeta) y 5,7 a 1 (fondo) |
| Gris de contexto | ■ | `#8C939A` | Barras que NO son el mensaje | 3,1 a 1 (gráfico) |
| Dorado | ■ | `#B8860B` | Color de marca en formas y barras destacadas | 3,3 a 1 (gráfico) |
| Dorado de banda | ■ | `#C99A2E` | Filete de la franja, botón activo | letra grafito encima: 6,1 a 1 |
| Dorado de texto | ■ | `#7A5A0C` | Dorado apto para letras sobre fondo claro | 5,8 a 1 |
| Rojo óxido | ■ | `#B23A2B` | Lo que faltó (problema) | 5,9 a 1; letra blanca encima: 5,9 a 1 |
| Fondo de página | ■ | `#F6F3EC` | Papel cálido detrás de las tarjetas | — |
| Tarjeta | ■ | `#FFFFFF` | Fondo de los visuales | — |
| Borde | ■ | `#DDD7C9` | Borde de tarjetas y cuadrícula suave | — |
| Verde (estado «bien») | ■ | `#2E7D4F` | Sólo estado «bien» de KPI y cascadas, siempre con texto o ícono | — |

**Por qué hay dos dorados:** el dorado de marca no alcanza como letra sobre fondo claro; por eso existe un dorado oscuro para texto. Elegir el color es decidir para qué se usa.
**Combinaciones que se evitan** (según la documentación de accesibilidad): verde con rojo, azul con gris, verde con gris, verde con azul, entre otras. La paleta no usa azul y el verde no se pone junto al rojo en el mismo gráfico.
**Colores con nombre del tema** (para formato condicional con Valor de campo, según la documentación): `bad` = rojo, `neutral` = dorado, `foregroundNeutralTertiary` = gris de contexto, `good` = verde.

## 3. Tipografía (sólo lo que trae Power BI Desktop)
| Uso | Fuente | Tamaño |
|---|---|---|
| Título de página (conclusión) | Segoe UI Semibold | 20 pt |
| Cifra de indicador (callout) | Segoe UI Semibold | 28 pt |
| Título de visual | Segoe UI Semibold | 12 pt |
| Recomendación | Segoe UI | 14 pt |
| Etiquetas, ejes, valores | Segoe UI | 10 pt |
| Pie: fuente y límites | Segoe UI | 9 pt (mínimo; sólo en el pie) |
Sin fuentes externas: otra tipografía puede no estar instalada en la computadora de quien lee el informe.

## 4. Grilla y márgenes (página 16:9, 1280 por 720 píxeles)
- Margen exterior: **24**. Separación entre visuales: **16**. Doce columnas de ancho útil (del margen izquierdo al derecho).
- **Franja superior** (0 a 56): marca a la izquierda (posición 24 y 12), navegador de páginas a la derecha (posición 848 y 12, 408 por 32).
- **Título de página** (posición 24 y 72, ancho completo, 56 de alto, 20 pt): máximo dos líneas.
- **Fila de indicadores** (y 136, 104 de alto): cuatro tarjetas de tres columnas (296 de ancho; x = 24, 336, 648 y 960).
- **Gráfico principal** (siete columnas: x 24, 712 de ancho) y **gráfico de apoyo** (cinco columnas: x 752, 504 de ancho).
- **Recomendación o definición** (ancho completo) y **pie** (y 692, 9 pt) con la fuente y los límites.
- Los visuales se alinean con Formato > Alinear y Distribuir; nunca a ojo. La tarjeta de indicador lleva una barra de acento de 6 a la izquierda.

## 5. Jerarquía de la página
1. Título = conclusión. 2. Indicadores (lo primero que se busca). 3. Gráfico principal (la evidencia). 4. Gráfico de apoyo o detalle. 5. Recomendación y límites.
Todo visual responde una pregunta de la decisión; si no, se saca (o va a la página de detalle).

## 6. Páginas del informe final
| Página | Fondo | Qué lleva | Maqueta |
|---|---|---|---|
| Inicio | `fondo_portada.png` | La pregunta madre, una línea de contexto, tres botones (uno principal) | `maqueta_01_portada.png` |
| Resumen | `fondo_pagina.png` | Cuatro indicadores, ventas por mes, ventas por sucursal, recomendación | `maqueta_02_resumen.png` |
| Faltó | `fondo_pagina.png` | Barras de % en quiebre (rojo = Neuquén y Trelew), indicador, comparación, definición | `maqueta_03_falto.png` |
| Sobró | `fondo_pagina.png` | Cobertura de jardinería (dorado = Posadas y Oberá), valor parado, marcadores, qué hacer | `maqueta_04_sobro.png` |
| Detalle (oculta) | `fondo_pagina.png` | Drill-through por sucursal: tabla por categoría, título dinámico, botón Atrás | — |
| Tooltip (oculta) | blanco | Dos tarjetas con las cifras de la sucursal bajo el mouse | — |
| Control (oculta) | `fondo_pagina.png` | La página `Resumen` del módulo 10: tablas de control que cierran | — |

## 7. Todo se logra con visuales nativos
Cuadros de texto (marca, título, recomendación, definición), tarjetas (indicadores), gráficos de barras y de columnas, botones de acción (Navegación de página y Atrás), Navegador de páginas, Navegador de marcadores, tabla, página de tooltip y de drill-through. Sin visuales de terceros, sin HTML, sin fuentes externas.

## 8. Qué no hacer
Torta con muchas porciones, eje de barras que no empieza en cero, 3D, doble eje, leyendas repetidas, ocho colores en un gráfico, texto sobre un color sin contraste, información clave sólo en un tooltip, fondos con texto dentro de la imagen.
