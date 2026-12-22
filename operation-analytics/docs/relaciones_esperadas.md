
## Validación exploratoria de relaciones entre tablas

Se espera encontrar las relaciones entre tablas detalladas anteriormente, de acuerdo con la estructura y las columnas disponibles en el dataset.

Esta instancia tiene un carácter exploratorio y no implica la definición formal de claves primarias (PK) y foráneas (FK), ya que esto se realizará posteriormente durante la construcción del modelo de datos en SQL Server.

Antes de avanzar con esa etapa, se realizará una validación preliminar utilizando Python, con dos objetivos:

- Comprobar que los identificadores de las tablas relacionadas tengan correspondencia.
- Detectar posibles inconsistencias, registros sin correspondencia y relaciones inesperadas.

Además de servir como control de calidad previo a la carga de los datos, esta actividad representa una oportunidad para practicar la manipulación y validación de datos entre distintas tablas utilizando Python.

| Tabla principal (PK) | Tabla relacionada (FK) | Columna de relación | Cardinalidad |
| -------------------- | ---------------------- | ------------------- | ------------ |
| `categorias` | `productos` | `categoria_id` | 1:N |
| `proveedores` | `productos` | `proveedor_id` | 1:N |
| `proveedores` | `ordenes_compra` | `proveedor_id` | 1:N |
| `clientes` | `pedidos` | `cliente_id` | 1:N |
| `depositos` | `pedidos` | `deposito_id` | 1:N |
| `depositos` | `ordenes_compra` | `deposito_id` | 1:N |
| `depositos` | `movimientos_stock` | `deposito_id` | 1:N |
| `depositos` | `stock_inicial` | `deposito_id` | 1:N |
| `productos` | `detalle_pedidos` | `producto_id` | 1:N |
| `productos` | `detalle_compras` | `producto_id` | 1:N |
| `productos` | `movimientos_stock` | `producto_id` | 1:N |
| `productos` | `stock_inicial` | `producto_id` | 1:N |
| `pedidos` | `detalle_pedidos` | `pedido_id` | 1:N |
| `pedidos` | `pagos` | `pedido_id` | 1:1 esperado |
| `pedidos` | `envios` | `pedido_id` | 1:1 esperado |
| `pedidos` | `eventos_pedido` | `pedido_id` | 1:N |
| `pedidos` | `devoluciones` | `pedido_id` | 1:N |
| `ordenes_compra` | `detalle_compras` | `compra_id` | 1:N |
| `transportistas` | `envios` | `transportista_id` | 1:N |

### Relaciones pendientes de investigar

- `ordenes_compra` ↔ `movimientos_stock`: revisar si la columna `referencia` permite identificar la orden de compra que originó cada ingreso de mercadería.
- `devoluciones` ↔ `detalle_pedidos`: ambas tablas comparten `pedido_id`, pero no existe un identificador de producto o de línea de detalle en `devoluciones` para identificar qué producto fue devuelto.

#### Conclusiones:
- Todas las relaciones entre tablas presentan correspondencia completa.
- No se encontraron IDs sin correspondencia entre las tablas principales y las relacionadas.
- Todos los identificadores utilizados en las tablas relacionadas existen en sus respectivas tablas principales.