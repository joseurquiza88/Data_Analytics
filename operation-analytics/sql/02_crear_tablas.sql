
/*
    Paso 2: crear la tabla staging y cargar el CSV original.
*/

USE [EcommerceOperations];
GO

-- Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_categorias', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_categorias
    (
        categoria_id      NVARCHAR(100) NULL,
        categoria_nombre  NVARCHAR(100) NULL,
        codigo_categoria  NVARCHAR(50) NULL
    );
END;
GO

-- Evitar duplicar filas si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_categorias)
    THROW 50001, 'La tabla stg_categorias ya contiene datos. No se realizó otra carga.', 1;
GO

-- Importar los datos desde el CSV.
BULK INSERT dbo.stg_categorias
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\categorias.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- Elimina los registros pero no la tabla
TRUNCATE TABLE dbo.stg_categorias;
-- GO

-- Confirma la cantidad cargada.
-- devuelve el número de elementos de un grupo
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_categorias;


SELECT *
FROM dbo.stg_categorias;

----------------------------------------------------------------------------------------------------------------------

-- Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_clientes', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_clientes
    (				

        cliente_id          NVARCHAR(100) NULL,
        cliente_nombre      NVARCHAR(100) NULL,
        email               NVARCHAR(50) NULL,
        telefono            NVARCHAR(50) NULL,
        ciudad              NVARCHAR(50) NULL,
        provincia           NVARCHAR(50) NULL,
        fecha_registro      NVARCHAR(50) NULL,
        segmento            NVARCHAR(50) NULL
    );
END;
GO

-- Evitar duplicar filas si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_clientes)
    THROW 50001, 'La tabla stg_clientes ya contiene datos. No se realizó otra carga.', 1;
GO

-- Importar los datos desde el CSV.
BULK INSERT dbo.stg_clientes
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\clientes.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- Elimina los registros pero no la tabla
TRUNCATE TABLE dbo.stg_clientes;
-- GO

-- Confirma la cantidad cargada.
-- devuelve el número de elementos de un grupo
SELECT *
FROM dbo.stg_clientes;


SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_clientes;


----------------------------------------------------------------------------------------------------------------------

-- Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_depositos', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_depositos
    (				
        deposito_id          NVARCHAR(100) NULL,
        deposito_nombre      NVARCHAR(100) NULL,
        ciudad               NVARCHAR(50) NULL,
        provincia            NVARCHAR(50) NULL

    );
END;
GO
			

-- Evitar duplicar filas si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_depositos)
    THROW 50001, 'La tabla stg_depositos ya contiene datos. No se realizó otra carga.', 1;
GO

-- Importar los datos desde el CSV.
BULK INSERT dbo.stg_depositos
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\depositos.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- Elimina los registros pero no la tabla
TRUNCATE TABLE dbo.stg_depositos;
-- GO

-- Confirma la cantidad cargada.
-- devuelve el número de elementos de un grupo
SELECT *
FROM dbo.stg_depositos;

SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_depositos;



----------------------------------------------------------------------------------------------------------------------

-- Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_detalle_compras', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_detalle_compras
    (				
        detalle_compra_id   NVARCHAR(100) NULL,
        compra_id           NVARCHAR(100) NULL,
        producto_id         NVARCHAR(50) NULL,
        cantidad            NVARCHAR(50) NULL,
        costo_unitario_ars  NVARCHAR(50) NULL,
        total_linea_ars     NVARCHAR(50) NULL,
        total_calculado     NVARCHAR(50) NULL
					
    );
END;
GO
			

-- Evitar duplicar filas si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_detalle_compras)
    THROW 50001, 'La tabla stg_detalle_compras ya contiene datos. No se realizó otra carga.', 1;
GO

-- Importar los datos desde el CSV.
BULK INSERT dbo.stg_detalle_compras
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\detalle_compras.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- Elimina los registros pero no la tabla
TRUNCATE TABLE dbo.stg_detalle_compras;
-- GO

-- Confirma la cantidad cargada.
-- devuelve el número de elementos de un grupo
SELECT *
FROM dbo.stg_detalle_compras;

SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_detalle_compras;


----------------------------------------------------------------------------------------------------------------------

-- Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_detalle_pedido', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_detalle_pedido
    (				
        detalle_id   NVARCHAR(100) NULL,
        pedido_id           NVARCHAR(100) NULL,
        producto_id         NVARCHAR(50) NULL,
        cantidad            NVARCHAR(50) NULL,
        precio_unitario_ars  NVARCHAR(50) NULL,
        descuento_pct     NVARCHAR(50) NULL,
        total_linea_ars     NVARCHAR(50) NULL
					
    );
END;
GO
			
						

-- Evitar duplicar filas si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_detalle_pedido)
    THROW 50001, 'La tabla stg_detalle_pedido ya contiene datos. No se realizó otra carga.', 1;
GO

-- Importar los datos desde el CSV.
BULK INSERT dbo.stg_detalle_pedido
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\detalle_pedido.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- Elimina los registros pero no la tabla
TRUNCATE TABLE dbo.stg_detalle_pedido;
-- GO

-- Confirma la cantidad cargada.
-- devuelve el número de elementos de un grupo
SELECT *
FROM dbo.stg_detalle_pedido;

SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_detalle_pedido;


----------------------------------------------------------------------------------------------------------------------

-- Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_devoluciones', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_devoluciones
    (				
        devolucion_id   NVARCHAR(100) NULL,
        pedido_id           NVARCHAR(100) NULL,
        fecha_solicitud         NVARCHAR(50) NULL,
        fecha_procesamiento            NVARCHAR(50) NULL,
        motivo  NVARCHAR(50) NULL,
        estado_devolucion     NVARCHAR(50) NULL,
        diff_dias     NVARCHAR(50) NULL,
        year_procesamiento     NVARCHAR(50) NULL
					
    );
END;
GO
			

						

-- Evitar duplicar filas si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_devoluciones)
    THROW 50001, 'La tabla stg_devoluciones ya contiene datos. No se realizó otra carga.', 1;
GO

-- Importar los datos desde el CSV.
BULK INSERT dbo.stg_devoluciones
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\devoluciones.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- Elimina los registros pero no la tabla
TRUNCATE TABLE dbo.stg_devoluciones;
-- GO

-- Confirma la cantidad cargada.
-- devuelve el número de elementos de un grupo
SELECT *
FROM dbo.stg_devoluciones;

SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_devoluciones;

----------------------------------------------------------------------------------------------------------------------

-- Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_envios', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_envios
    (				
        envio_id                NVARCHAR(100) NULL,
        pedido_id               NVARCHAR(100) NULL,
        transportista_id        NVARCHAR(50) NULL,
        codigo_seguimiento      NVARCHAR(50) NULL,
        fecha_despacho          NVARCHAR(50) NULL,
        fecha_inicio_transito   NVARCHAR(50) NULL,
        fecha_entrega_estimada  NVARCHAR(50) NULL,
        fecha_entrega_real      NVARCHAR(50) NULL,
        estado_envio            NVARCHAR(50) NULL,
        costo_logistico_ars     NVARCHAR(50) NULL
					
    );
END;
GO

						

-- Evitar duplicar filas si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_envios)
    THROW 50001, 'La tabla stg_envios ya contiene datos. No se realizó otra carga.', 1;
GO

-- Importar los datos desde el CSV.
BULK INSERT dbo.stg_envios
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\envios.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- Elimina los registros pero no la tabla
TRUNCATE TABLE dbo.stg_envios;
-- GO

-- Confirma la cantidad cargada.
-- devuelve el número de elementos de un grupo
SELECT *
FROM dbo.stg_envios;

SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_envios;


--------------------------------------------------------------------------------

-- 1. Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_eventos_pedido', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_eventos_pedido
    (
        evento_id          NVARCHAR(100) NULL,
        pedido_id          NVARCHAR(100) NULL,
        etapa              NVARCHAR(100) NULL,
        fecha_hora_evento  NVARCHAR(50) NULL
    );
END;
GO


-- 2. Evitar duplicar registros si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_eventos_pedido)
BEGIN
    THROW 50001,
    'La tabla stg_eventos_pedido ya contiene datos. No se realizó otra carga.',
    1;
END;
GO

-- 3. Importar los datos desde el CSV.
BULK INSERT dbo.stg_eventos_pedido
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\eventos_pedido.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 4. Validar los registros importados.
SELECT *
FROM dbo.stg_eventos_pedido;

-- 5. Comprobar la cantidad de registros.
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_eventos_pedido;
GO

-- Vaciar la tabla si fuera necesario realizar una nueva carga.
TRUNCATE TABLE dbo.stg_eventos_pedido;
-- GO



--------------------------------------------------------------------------------

-- 1. Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_movimientos_stock', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_movimientos_stock
    (
        movimiento_id        NVARCHAR(100) NULL,
        producto_id          NVARCHAR(100) NULL,
        deposito_id          NVARCHAR(100) NULL,
        fecha_movimiento     NVARCHAR(50) NULL,
        tipo_movimiento      NVARCHAR(50) NULL,
        cantidad             NVARCHAR(50) NULL,
        referencia           NVARCHAR(50) NULL
    );
END;
GO
						


-- 2. Evitar duplicar registros si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_movimientos_stock)
BEGIN
    THROW 50001,
    'La tabla stg_movimientos_stock ya contiene datos. No se realizó otra carga.',
    1;
END;
GO

-- 3. Importar los datos desde el CSV.
BULK INSERT dbo.stg_movimientos_stock
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\movimientos_stock.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 4. Validar los registros importados.
SELECT *
FROM dbo.stg_movimientos_stock;

-- 5. Comprobar la cantidad de registros.
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_movimientos_stock;
GO

-- Vaciar la tabla si fuera necesario realizar una nueva carga.
TRUNCATE TABLE dbo.stg_movimientos_stock;
-- GO



--------------------------------------------------------------------------------

-- 1. Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_ordenes_compra', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_ordenes_compra
    (
        compra_id             NVARCHAR(100) NULL,
        proveedor_id          NVARCHAR(100) NULL,
        deposito_id           NVARCHAR(100) NULL,
        fecha_orden_compra    NVARCHAR(50) NULL,
        fecha_recepcion       NVARCHAR(50) NULL,
        dias_entrega          NVARCHAR(50) NULL,
        estado_compra         NVARCHAR(50) NULL,
        total_compra_ars      NVARCHAR(50) NULL,
        dias_hasta_recepcion  NVARCHAR(50) NULL
    );
END;
GO
						
								


-- 2. Evitar duplicar registros si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_ordenes_compra)
BEGIN
    THROW 50001,
    'La tabla stg_ordenes_compra ya contiene datos. No se realizó otra carga.',
    1;
END;
GO

-- 3. Importar los datos desde el CSV.
BULK INSERT dbo.stg_ordenes_compra
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\ordenes_compra.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 4. Validar los registros importados.
SELECT *
FROM dbo.stg_ordenes_compra;

-- 5. Comprobar la cantidad de registros.
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_ordenes_compra;
GO

-- Vaciar la tabla si fuera necesario realizar una nueva carga.
TRUNCATE TABLE dbo.stg_ordenes_compra;
-- GO


--------------------------------------------------------------------------------

-- 1. Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_pagos', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_pagos
    (
        pago_id             NVARCHAR(100) NULL,
        pedido_id           NVARCHAR(100) NULL,
        fecha_hora_pago     NVARCHAR(100) NULL,
        monto_ars           NVARCHAR(50) NULL,
        metodo_pago         NVARCHAR(50) NULL,
        estado_pago         NVARCHAR(50) NULL,
        referencia_pago     NVARCHAR(50) NULL
    );
END;
GO
						
								
						


-- 2. Evitar duplicar registros si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_pagos)
BEGIN
    THROW 50001,
    'La tabla stg_pagos ya contiene datos. No se realizó otra carga.',
    1;
END;
GO

-- 3. Importar los datos desde el CSV.
BULK INSERT dbo.stg_pagos
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\pagos.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 4. Validar los registros importados.
SELECT *
FROM dbo.stg_pagos;

-- 5. Comprobar la cantidad de registros.
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_pagos;
GO

-- Vaciar la tabla si fuera necesario realizar una nueva carga.
TRUNCATE TABLE dbo.stg_pagos;
-- GO


--------------------------------------------------------------------------------

-- 1. Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_pedidos', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_pedidos
    (
        pedido_id                   NVARCHAR(100) NULL,
        cliente_id                  NVARCHAR(100) NULL,
        deposito_id                 NVARCHAR(100) NULL,
        fecha_hora_confirmacion     NVARCHAR(50) NULL,
        estado_pedido               NVARCHAR(50) NULL,
        subtotal_ars                NVARCHAR(50) NULL,
        descuento_ars               NVARCHAR(50) NULL,
        costo_envio_ars             NVARCHAR(50) NULL,
        total_ars                   NVARCHAR(50) NULL,
        hora_confirmacion           NVARCHAR(50) NULL,
        descuento_pct               NVARCHAR(50) NULL

    );
END;
GO
						
										
								
						


-- 2. Evitar duplicar registros si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_pedidos)
BEGIN
    THROW 50001,
    'La tabla stg_pedidos ya contiene datos. No se realizó otra carga.',
    1;
END;
GO

-- 3. Importar los datos desde el CSV.
BULK INSERT dbo.stg_pedidos
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\pedidos.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 4. Validar los registros importados.
SELECT *
FROM dbo.stg_pedidos;

-- 5. Comprobar la cantidad de registros.
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_pedidos;
GO

-- Vaciar la tabla si fuera necesario realizar una nueva carga.
TRUNCATE TABLE dbo.stg_pedidos;
-- GO



--------------------------------------------------------------------------------

-- 1. Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_productos', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_productos
    (
        producto_id             NVARCHAR(100) NULL,
        producto_nombre         NVARCHAR(100) NULL,
        categoria_id            NVARCHAR(100) NULL,
        proveedor_id            NVARCHAR(50) NULL,
        precio_lista_ars        NVARCHAR(50) NULL,
        costo_unitario_ars      NVARCHAR(50) NULL,
        peso_kg                 NVARCHAR(50) NULL,
        fecha_alta              NVARCHAR(50) NULL,
        activo                  NVARCHAR(50) NULL,
        diferencia_precio_costo NVARCHAR(50) NULL,
        margen_bruto_pct        NVARCHAR(50) NULL

    );
END;
GO
						
										
										
								
						


-- 2. Evitar duplicar registros si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_productos)
BEGIN
    THROW 50001,
    'La tabla stg_productos ya contiene datos. No se realizó otra carga.',
    1;
END;
GO

-- 3. Importar los datos desde el CSV.
BULK INSERT dbo.stg_productos
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\productos.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 4. Validar los registros importados.
SELECT *
FROM dbo.stg_productos;

-- 5. Comprobar la cantidad de registros.
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_productos;
GO

-- Vaciar la tabla si fuera necesario realizar una nueva carga.
TRUNCATE TABLE dbo.stg_productos;
-- GO




--------------------------------------------------------------------------------

-- 1. Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_proveedores', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_proveedores
    (
        proveedor_id                    NVARCHAR(100) NULL,
        proveedor_nombre                NVARCHAR(100) NULL,
        ciudad                          NVARCHAR(100) NULL,
        plazo_entrega_promedio_dias     NVARCHAR(50) NULL,
        activo                          NVARCHAR(50) NULl
    );
END;
GO
						
							
							
								
-- 2. Evitar duplicar registros si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_proveedores)
BEGIN
    THROW 50001,
    'La tabla stg_proveedores ya contiene datos. No se realizó otra carga.',
    1;
END;
GO

-- 3. Importar los datos desde el CSV.
BULK INSERT dbo.stg_proveedores
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\proveedores.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 4. Validar los registros importados.
SELECT *
FROM dbo.stg_proveedores;

-- 5. Comprobar la cantidad de registros.
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_proveedores;
GO

-- Vaciar la tabla si fuera necesario realizar una nueva carga.
TRUNCATE TABLE dbo.stg_proveedores;
-- GO



--------------------------------------------------------------------------------

-- 1. Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_stock_inicial', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_stock_inicial
    (
        producto_id       NVARCHAR(100) NULL,
        deposito_id       NVARCHAR(100) NULL,
        stock_inicial     NVARCHAR(100) NULL,
    );
END;
GO
						
				
			
								
-- 2. Evitar duplicar registros si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_stock_inicial)
BEGIN
    THROW 50001,
    'La tabla stg_stock_inicial ya contiene datos. No se realizó otra carga.',
    1;
END;
GO

-- 3. Importar los datos desde el CSV.
BULK INSERT dbo.stg_stock_inicial
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\stock_inicial.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 4. Validar los registros importados.
SELECT *
FROM dbo.stg_stock_inicial;

-- 5. Comprobar la cantidad de registros.
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_stock_inicial;
GO

-- Vaciar la tabla si fuera necesario realizar una nueva carga.
TRUNCATE TABLE dbo.stg_stock_inicial;
-- GO


--------------------------------------------------------------------------------

-- 1. Crear la tabla si todavía no existe.
IF OBJECT_ID(N'dbo.stg_transportistas', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.stg_transportistas
    (
        transportista_id        NVARCHAR(100) NULL,
        transportista_nombre    NVARCHAR(100) NULL

    );
END;
GO
						
				
			
								
-- 2. Evitar duplicar registros si se vuelve a ejecutar el script.
IF EXISTS (SELECT 1 FROM dbo.stg_transportistas)
BEGIN
    THROW 50001,
    'La tabla stg_transportistas ya contiene datos. No se realizó otra carga.',
    1;
END;
GO

-- 3. Importar los datos desde el CSV.
BULK INSERT dbo.stg_transportistas
FROM N'D:\Josefina\Proyectos\Datascience\Data_Analytics\operation-analytics\data\stg\transportistas.csv'
WITH
(
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0d0a',
    CODEPAGE = '65001',
    FIELDQUOTE = '"',
    TABLOCK
);
GO

-- 4. Validar los registros importados.
SELECT *
FROM dbo.stg_transportistas;

-- 5. Comprobar la cantidad de registros.
SELECT COUNT_BIG(*) AS filas_cargadas
FROM dbo.stg_transportistas;
GO

-- Vaciar la tabla si fuera necesario realizar una nueva carga.
TRUNCATE TABLE dbo.stg_transportistas;
-- GO