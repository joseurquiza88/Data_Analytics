# Prompts del bonus 8 (Power BI con Claude por MCP)

Regla: primero solo lectura (`--readonly`), sobre el caso ficticio, y siempre con una cifra de control para comparar. Cliente: Claude Desktop, con el servidor local registrado en `claude_desktop_config.json` (ejemplo en `claude_desktop_config.ejemplo.json`).

1. Conexión y lectura (solo lectura)
   «Conectate al modelo abierto en Power BI Desktop. No modifiques nada. Listá las tablas, las columnas y las medidas.»

2. Auditoría de relaciones (solo lectura)
   «Para cada relación decime el grano de cada lado, la cardinalidad, el sentido del filtro y si está activa. Marcá cualquier relación que parezca riesgosa y explicá por qué.»
   Comparar con el módulo 6: tres tablas de hechos, cuatro dimensiones, una relación inactiva por la fecha de entrega.

3. Explicación de negocio (solo lectura)
   «Explicame en palabras de negocio qué preguntas responde este modelo.»

4. Crear una medida (solo sobre una COPIA del informe, con un respaldo y el servidor sin `--readonly`)
   «Conectate a la copia abierta en Power BI Desktop y creá en la tabla de ventas la medida Ventas netas 2025, que calcule Ventas netas con calendario[anio] = 2025.»
   Aprobar la herramienta en el cartel de permiso de Claude Desktop sólo después de leerla.

5. Medida contra cifra de control (cifra: ventas netas 2025 en `cifras_de_control.md`)
   «Ejecutá una consulta DAX que devuelva la medida Ventas netas 2025. Después comparala con esta cifra de control: [pegá la cifra]. Si no coincide, no cambies nada: explicame por qué.»

6. Documentación
   «Agregá a la medida Ventas netas 2025 una descripción que explique su lógica en palabras de negocio. Mostrame el texto antes de aplicarlo.»

Antes de escribir: copia del informe y respaldo, confirmación en cada edición, revisión humana. Con datos reales: consultar la política de la organización.
