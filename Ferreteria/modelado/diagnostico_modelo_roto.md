# Diagnóstico: «mirá este modelo y decime qué está mal» (caso Tornillo Dorado)

Un colega armó este modelo de Tornillo Dorado y los números no cierran. Leé la descripción, marcá cada falla y escribí qué concepto la explica (grano, clave, cardinalidad, sentido del filtro, ambigüedad, copo de nieve, rol, tipo de dato, medida). Las respuestas están abajo: no las mires antes.

## El modelo
1. La tabla `ventas_ancha` trae, en cada línea de venta, el nombre del producto, de la subcategoría, de la categoría y del proveedor, además de la sucursal.
2. `vendedores` está relacionada con `ventas[vendedor_id]` y también con `sucursales[sucursal_id]`.
3. `metas` (una fila por sucursal y mes) está relacionada directamente con `ventas` por `sucursal_id`, de varios a varios.
4. `stock` está relacionada con `ventas` por `producto_id` y el filtro viaja en ambos sentidos.
5. `productos` → `subcategorias` → `categorias` están encadenadas, con filtro en ambos sentidos entre ellas.
6. El calendario cubre solo 2025, no está marcado como tabla de fechas, y `ventas[fecha_pedido]` y `ventas[fecha_entrega]` están las dos activas contra la misma tabla.
7. `ventas[producto_id]` es de tipo texto y `productos[producto_id]` es de tipo número.
8. En el informe, la tarjeta «Precio» suma `precio_unitario` y otra tarjeta suma las unidades de `stock` de todo el año.

## Respuestas (no mirar antes)
1. **Normalización y grano:** se repiten datos que pertenecen a otras tablas; los nombres de categoría y proveedor deben vivir en sus dimensiones y la tabla de ventas guardar solo claves.
2. **Ambigüedad y esquema en estrella:** dos caminos entre `sucursales` y `ventas`; cada dimensión se conecta al hecho, no a otra dimensión.
3. **Grano y cardinalidad:** dos hechos de distinto grano no se relacionan entre sí; la meta se repetiría por cada línea. Se comparan por dimensiones comunes (sucursal y calendario).
4. **Sentido del filtro y grano:** `stock` y `ventas` no se relacionan directamente; la bidireccional agrega rutas y costo sin necesidad.
5. **Copo de nieve y sentido:** conviene aplanar la dimensión producto; la bidireccional entre dimensiones encadenadas es innecesaria y arriesgada.
6. **Tabla de fechas y rol:** el calendario debe cubrir todas las fechas de los hechos en años completos y marcarse; solo una relación puede estar activa, la otra queda inactiva y se usa con USERELATIONSHIP.
7. **Tipo de dato y clave:** las dos columnas de una relación deben tener el mismo tipo; se corrige en Power Query.
8. **Medidas y grano:** sumar un precio unitario no tiene sentido (se oculta la columna y se ofrece una medida); sumar fotos de stock de distintos meses mezcla grano: se toma el último corte.

**Puntaje:** una por cada falla con su concepto correcto (de 8). Con menos de 6, repasá los módulos 5b, 5c y 5d.
