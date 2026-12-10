# Pedidos del bonus 9 (Claude Desktop con proyectos PBIP)

Actualizado el 30/10/2026: la práctica se hace con Claude Desktop, sin terminal. Git queda para el bonus 10.

## Antes de empezar
- Guardá el informe como proyecto en una carpeta con ruta corta, por ejemplo `C:\proyectos\tornillo`.
- Copiá esa carpeta entera como respaldo: `C:\proyectos\tornillo_respaldo`.
- En Power BI Desktop (agosto de 2026 o posterior): Archivo > Opciones y configuración > Opciones > Características en versión preliminar > «Detectar y recargar cambios externos de PBIP» (en inglés, *Detect and reload external PBIP changes*). Reiniciá Desktop.
- Guardá en Desktop antes de cada pedido: aplicar cambios externos descarta lo que no guardaste.

## Acceso solo a la carpeta del proyecto (elegí uno)

**A. Extensión de archivos (servidor Filesystem).** Se configura en `claude_desktop_config.json` (Configuración > Desarrollador > Editar configuración). Solo ve las carpetas que figuran como argumentos. Necesita Node.js. Después de guardar, cerrá Claude Desktop por completo y volvé a abrirlo.

```json
{
  "mcpServers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "C:\\proyectos\\tornillo"]
    }
  }
}
```

Si ya tenés otro servidor (por ejemplo, el de modelado del bonus 8), agregá `"filesystem"` dentro del mismo `"mcpServers"`, sin borrar el otro.
Con Claude Desktop instalado desde la Microsoft Store, el archivo está en `%LOCALAPPDATA%\Packages\Claude_<código>\LocalCache\Roaming\Claude\`; con el instalador, en `%APPDATA%\Claude\`. Usá el botón «Editar configuración» y no lo busques a mano.

**B. Cowork (planes pagos).** En el cuadro de mensaje elegí Cowork, conectá la carpeta `C:\proyectos\tornillo` y elegí el modo de aprobación manual.

En los dos casos, Claude pide permiso antes de actuar. Leé qué archivo va a tocar y qué cambia. Aprobá pedido por pedido: no des un permiso permanente para escribir.

## Pedidos

1. Comprobar el alcance
   «¿A qué carpetas tenés acceso?»
   Debe responder una sola: la del proyecto.

2. Leer sin tocar
   «Leé el proyecto de esta carpeta sin modificar nada. Explicame qué hay en la carpeta del modelo y en la del informe, y listá las medidas de la tabla donde está Ventas netas.»

3. Un cambio chico, con vista previa
   «En el archivo TMDL de la tabla donde está Ventas netas, agregá la medida Ventas netas 2024 con esta expresión, el mismo formato que Ventas netas y una descripción de una línea. Mostrame primero el cambio como vista previa, sin aplicarlo. No toques ningún otro archivo.»

   ```
   /// Ventas netas del año 2024. Se compara con la cifra de control del curso.
   measure 'Ventas netas 2024' = CALCULATE([Ventas netas], calendario[anio] = 2024)
   ```

   (Ventas netas 2025 es la medida del bonus 8, creada con el servidor de modelado: acá se usa otro año para no repetir.)

4. Aplicar
   «Aplicá el cambio que me mostraste, sin agregar nada más.»
   Cuando pida permiso: ruta del archivo correcta, solo las líneas de la medida nueva, ninguna línea borrada. Si no, rechazá.

## Después, en Desktop
- Si el proyecto estaba abierto: «Aplicar cambios externos» en el aviso. Si estaba cerrado: abrí el `.pbip`.
- Panel Datos: la medida Ventas netas 2024 y su descripción.
- Tarjeta con Ventas netas 2024: tiene que dar la cifra de control de `material\cifras_de_control.md` (ventas netas 2024: $ 805.227.959).
- Si coincide: borrá la página de prueba y guardá. Si no: cerrá sin guardar, reemplazá la carpeta por el respaldo y pedí un cambio más chico.

## Lista de revisión
- [ ] Claude tiene acceso solo a la carpeta del proyecto.
- [ ] Hay respaldo de la carpeta y guardé en Desktop antes de pedir.
- [ ] Leí la vista previa: un solo archivo, solo las líneas pedidas.
- [ ] Aprobé ese pedido y no un permiso permanente.
- [ ] Desktop abrió el proyecto sin errores.
- [ ] La cifra de control coincide.

## Con terminal
Lo mismo se hace con Claude Code desde la carpeta del proyecto, con la misma regla: una carpeta, un cambio chico y revisión. En el bonus 10 se suma Git para versionar cada cambio.

## Qué viaja
Lo que Claude lee del proyecto (estructura, medidas y, en los archivos de los visuales, a veces valores de los datos) llega al proveedor del modelo de lenguaje. Con datos sensibles, se trabaja solo con autorización.
