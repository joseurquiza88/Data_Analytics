# Lista de calidad visual · antes de publicar el informe final

Pasala página por página (Inicio, Resumen, Faltó, Sobró, Detalle, Tooltip y Control). Cada ítem se contesta con sí o no; si es no, se corrige en el lugar y se vuelve a mirar. Criterios de accesibilidad apoyados en la lista de verificación de la documentación de Microsoft (*Design Power BI Reports for Accessibility*); la grilla y la paleta son las de `guia_de_diseno_tornillo_dorado.md`.

| # | Ítem | Cómo se comprueba | Error típico y arreglo en el lugar |
|---|---|---|---|
| 1 | El título de la página es una conclusión con una cifra | Leelo sin mirar el gráfico: ¿dice qué pasa? | «Quiebres por sucursal» describe. Reescribilo: «El 71,8 % de las combinaciones … estuvo bajo el mínimo». |
| 2 | Un solo mensaje por página y cada visual responde una pregunta | Para cada visual: ¿qué pregunta responde? | Visual «por si acaso»: sacalo o pasalo a `Detalle`. |
| 3 | El tema está aplicado y no hay colores sueltos | Ver > panel de formato: los colores salen de la paleta del tema | Color elegido a mano: restablecé a predeterminado y usá el color del tema. |
| 4 | Color con intención: gris de contexto y un solo color destacado | Entrecerrá los ojos (prueba de la mirada): ¿se ve qué importa? | Todas las barras con color: volvelas a gris y dejá sólo la que importa. |
| 5 | El color nunca es la única señal | Mirá la página en escala de grises: ¿se entiende? ¿están los valores o nombres escritos? | Rojo sin etiqueta: sumá el valor de cada barra y el nombre en el título. |
| 6 | Contraste: texto de al menos 4,5 a 1 y gráficos de al menos 3 a 1 | Contrastá con la tabla de la guía; los pares de la paleta ya están verificados | Gris claro sobre blanco: usá el gris de texto secundario de la paleta. |
| 7 | Texto de al menos 10 puntos (9 sólo en el pie) | Seleccioná el visual y mirá el tamaño | Etiquetas de 8 puntos: subilas a 10. |
| 8 | Todo alineado a la grilla: mismos márgenes (24), mismas separaciones (16), mismas alturas por fila | Seleccioná una fila de visuales: Alinear y Distribuir no debería mover nada | Tarjetas desalineadas por unos píxeles: seleccionalas y usá Alinear. |
| 9 | La franja, el título y el navegador están en el mismo lugar en todas las páginas | Pasá de página en página: nada «salta» | Página armada desde cero: duplicá la página modelo. |
| 10 | Sin elementos que engañan: eje de barras desde cero, sin 3D, sin doble eje, sin tortas de muchas porciones | Revisá cada gráfico | Eje que arranca en 40: ponelo en 0. |
| 11 | Sin ruido: sin leyendas repetidas, sin títulos de ejes redundantes, sin cuadrículas fuertes | Sacá un elemento: si el mensaje no cambia, sobraba | Leyenda de una sola serie: borrala. |
| 12 | Cada visual y cuadro de texto que informa tiene texto alternativo (hasta 250 caracteres) | Formato > General > Texto alternativo | Campo vacío: describí qué se quiere que se entienda. |
| 13 | Orden de tabulación = orden de lectura; lo decorativo está fuera del orden | Vista > Panel Selección > Orden de tabulación | Formas decorativas dentro del orden: ocultalas del orden. |
| 14 | Ninguna información clave está sólo en un tooltip | Mirá qué dice el tooltip: ¿está también en el título o la etiqueta? | Pasá la información al título o a la nota. |
| 15 | La navegación funciona con teclado y con mouse (Ctrl + clic en Desktop) | Recorré Inicio, Resumen, Faltó, Sobró, drill-through y botón Atrás | Botón sin acción: asignale Navegación de página. |
| 16 | Las partes suman el total y cada cifra tiene un único valor en todo el informe | Compará con la página `Control`: ventas $ 999.508.278, faltante 56 de 78, valor parado $ 9.663.000 | Una cifra distinta en dos páginas: volvé a la medida y corregí la definición. |
| 17 | Cada página declara cómo se mide y sus límites (definición, costo estándar, foto de fin de mes) | Leé el pie | Nota ausente: agregá la definición en la misma página. |
| 18 | Exportado a PDF, se lee sin textos cortados ni barras de desplazamiento | Archivo > Exportar y mirá cada página | Texto cortado: alargá el cuadro o acortá el título. |
