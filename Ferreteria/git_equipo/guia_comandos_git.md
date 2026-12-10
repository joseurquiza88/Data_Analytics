# Guía corta de comandos · Bonus 10 (equipo con GitHub y PBIP)

Trabajá en una carpeta LOCAL con ruta corta (por ejemplo `C:\proyectos\tornillo`), nunca dentro de Drive u OneDrive (criterio de Clika; Microsoft advierte de problemas al guardar en carpetas sincronizadas). El `.gitignore` es `material\claude_pbip\ejemplo.gitignore`.

## Una sola vez
- `git config core.autocrlf true` (Desktop usa fin de línea CRLF; evita diffs falsos)
- Repositorio de práctica: `clikatechia-ctrl/pbip-tornillo-practica` (privado, vacío, sin datos reales). Si creás uno propio: **Private**, vacío.
- `git remote add origin <dirección>` · `git branch -M main` · `git push -u origin main`

## Segunda persona
- `git clone <dirección>`
- `git switch -c <nombre-de-la-rama>` (un cambio por rama, nombre que lo explique)
- Guardar en Desktop ANTES de editar afuera; editar; guardar.
- `git status` · `git diff --stat` · `git diff`
- `git add .` · `git commit -m "mensaje claro"` · `git push -u origin <nombre-de-la-rama>`
- En GitHub: Pull request, leer «Files changed» con `checklist_pull_request.md`.

## Mantenerse al día y conflictos
- `git switch main` · `git pull` (traer lo último)
- En la rama propia: `git merge main`
- Si hay conflicto: abrir el archivo, buscar `<<<<<<<`, `=======`, `>>>>>>>`; elegir o combinar; borrar las tres marcas; guardar; `git add .` · `git commit`.
- Abrir el proyecto en Desktop y aceptar «Apply external changes» si aparece (sin cambios sin guardar).
- Para deshacer lo no guardado en Git: `git restore .`

## Entrega
- Con `main` actualizada: Desktop → Archivo → Guardar como → pbix, FUERA de la carpeta del repositorio.
- Verificar las cifras de control y publicar el pbix. El pbix no se sube a Git.
