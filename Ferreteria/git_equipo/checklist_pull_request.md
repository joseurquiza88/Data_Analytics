# Lista de revisión de un pull request · Bonus 10

## Quien abre el pull request
- [ ] Un solo cambio, chico, con un título que lo explica.
- [ ] Guardé en Desktop antes de editar afuera y probé el proyecto abierto en Desktop.
- [ ] Las cifras de control coinciden con `material\cifras_de_control.md`.
- [ ] No subí `cache.abf`, `localSettings.json` ni un pbix.

## Quien revisa (lee el diff, no solo el título)
- [ ] Los archivos cambiados son los esperados (TMDL: tablas y medidas; PBIR: páginas y visuales).
- [ ] No hay cambios en el modelo si el pedido era de una página.
- [ ] Ninguna medida se renombró o borró sin aviso (rompe visuales sin mensaje).
- [ ] No hay valores de datos nuevos en archivos de visuales (filtros, segmentaciones).
- [ ] No quedaron marcas de conflicto (`<<<<<<<`, `=======`, `>>>>>>>`).
- [ ] El repositorio es privado.

## Antes de publicar
- [ ] La rama `main` está actualizada y es la revisada.
- [ ] Guardar como pbix en Desktop, fuera de la carpeta del repositorio, con ruta corta.
- [ ] Ventas netas 2025 y Cumplimiento coinciden con las cifras de control.
- [ ] Revisé las etiquetas de sensibilidad (no se admiten en proyectos, según Microsoft).
